import React from 'react'

export interface ButtonProps
  extends React.ButtonHTMLAttributes<HTMLButtonElement> {
  variant?: 'default' | 'destructive' | 'outline' | 'secondary' | 'ghost' | 'link'
  size?: 'default' | 'sm' | 'lg' | 'icon'
  asChild?: boolean
}

const Button = React.forwardRef<HTMLButtonElement, ButtonProps>(
  ({ className = '', variant = 'default', size = 'default', asChild = false, children, ...props }, ref) => {
    // Build CSS classes
    let classes = 'btn '
    
    // Variant classes
    switch (variant) {
      case 'outline':
        classes += 'btn-outline '
        break
      case 'ghost':
        classes += 'btn-ghost '
        break
      case 'secondary':
        classes += 'btn-secondary '
        break
      default:
        classes += 'btn-primary '
    }
    
    // Size classes
    switch (size) {
      case 'sm':
        classes += 'btn-sm '
        break
      case 'lg':
        classes += 'btn-lg '
        break
      default:
        classes += 'btn-default '
    }
    
    classes += className
    
    if (asChild) {
      return (
        <span className={classes} ref={ref as any} {...props}>
          {children}
        </span>
      )
    }
    
    return (
      <button className={classes} ref={ref} {...props}>
        {children}
      </button>
    )
  }
)
Button.displayName = 'Button'

export { Button }
