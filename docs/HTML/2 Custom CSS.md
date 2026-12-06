### General Formatting for all elements
```html
<style>
    button {
        background-color: red;
        color: white;
        border: none;
        height: 36px;
        width: 105px;
    }
</style>

<button>
    Subscribe
</button>
<button>
    Follow
</button>
```

### Element Specific formatting
```html
<style>
    .subscribe-button {
        background-color: red;
        color: white;
        border: none;
        height: 36px;
        width: 105px;
    }
</style>

<button class="subscribe-button">
    Subscribe
</button>

<style>
    .follow-button {
        background-color: cyan;
        color: white;
        border: none;
        height: 36px;
        width: 105px;
    }
</style>

<button class="follow-button">
    Follow
</button>
```