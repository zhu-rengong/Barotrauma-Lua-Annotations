---@meta

--- Auto-generated from System.Xml.XDocument
--- Namespace: System.Xml.Linq

---@class CS.System.Xml.Linq.XAttribute: CS.System.Xml.Linq.XObject
---@field EmptySequence fun(): CS.System.Xml.Linq.XAttribute
---@field IsNamespaceDeclaration boolean
---@field Name CS.System.Xml.Linq.XName
---@field NextAttribute CS.System.Xml.Linq.XAttribute
---@field NodeType CS.System.Xml.XmlNodeType
---@field PreviousAttribute CS.System.Xml.Linq.XAttribute
---@field Value string
---@field package name CS.System.Xml.Linq.XName
---@field package next CS.System.Xml.Linq.XAttribute
---@field package value string
---@overload fun(other: CS.System.Xml.Linq.XAttribute): CS.System.Xml.Linq.XAttribute
---@overload fun(name: CS.System.Xml.Linq.XName, value: any): CS.System.Xml.Linq.XAttribute
CS.System.Xml.Linq.XAttribute = {}

---@package
---@return integer
function CS.System.Xml.Linq.XAttribute.GetDeepHashCode() end

---@package
---@param ns CS.System.Xml.Linq.XNamespace
---@return string
function CS.System.Xml.Linq.XAttribute.GetPrefixOfNamespace(ns) end

function CS.System.Xml.Linq.XAttribute.Remove() end

---@param value any
function CS.System.Xml.Linq.XAttribute.SetValue(value) end

---@return string
function CS.System.Xml.Linq.XAttribute.ToString() end

---@private
---@param name CS.System.Xml.Linq.XName
---@param value string
function CS.System.Xml.Linq.XAttribute.ValidateAttribute(name, value) end

---@class CS.System.Xml.Linq.XContainer: CS.System.Xml.Linq.XNode
---@field FirstNode CS.System.Xml.Linq.XNode
---@field LastNode CS.System.Xml.Linq.XNode
---@field package content any
CS.System.Xml.Linq.XContainer = {}

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XContainer.Add(content) end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XContainer.AddAttribute(a) end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XContainer.AddAttributeSkipNotify(a) end

---@package
---@param content any
function CS.System.Xml.Linq.XContainer.AddContentSkipNotify(content) end

---@private
---@param list any[]
---@param content any
function CS.System.Xml.Linq.XContainer.AddContentToList(list, content) end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XContainer.AddFirst(content) end

---@package
---@param n CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AddNode(n) end

---@package
---@param n CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AddNodeSkipNotify(n) end

---@package
---@param s string
function CS.System.Xml.Linq.XContainer.AddString(s) end

---@package
---@param s string
function CS.System.Xml.Linq.XContainer.AddStringSkipNotify(s) end

---@package
---@param n CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AppendNode(n) end

---@package
---@param n CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.AppendNodeSkipNotify(n) end

---@package
---@param sb CS.System.Text.StringBuilder
function CS.System.Xml.Linq.XContainer.AppendText(sb) end

---@private
---@param n CS.System.Xml.Linq.XNode
---@return string
---@return CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.CollectText(n) end

---@package
---@param e CS.System.Xml.Linq.XContainer
---@return boolean
function CS.System.Xml.Linq.XContainer.ContentsEqual(e) end

---@package
---@return integer
function CS.System.Xml.Linq.XContainer.ContentsHashCode() end

---@package
function CS.System.Xml.Linq.XContainer.ConvertTextToNode() end

---@return CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XContainer.CreateWriter() end

---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.DescendantNodes() end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.Descendants() end

---@param name CS.System.Xml.Linq.XName
---@return CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.Element(name) end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.Elements() end

---@package
---@param content any
---@return any
function CS.System.Xml.Linq.XContainer.GetContentSnapshot(content) end

---@package
---@param self boolean
---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.GetDescendantNodes(self) end

---@package
---@param name CS.System.Xml.Linq.XName
---@param self boolean
---@return fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.GetDescendants(name, self) end

---@private
---@param name CS.System.Xml.Linq.XName
---@return fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XContainer.GetElements(name) end

---@package
---@param value any
---@return string
function CS.System.Xml.Linq.XContainer.GetStringValue(value) end

---@private
---@return string
function CS.System.Xml.Linq.XContainer.GetTextOnly() end

---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.Nodes() end

---@package
---@param r CS.System.Xml.XmlReader
---@overload fun(r: CS.System.Xml.XmlReader, o: CS.System.Xml.Linq.LoadOptions)
function CS.System.Xml.Linq.XContainer.ReadContentFrom(r) end

---@package
---@async
---@param r CS.System.Xml.XmlReader
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
---@overload fun(r: CS.System.Xml.XmlReader, o: CS.System.Xml.Linq.LoadOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XContainer.ReadContentFromAsync(r, cancellationToken) end

---@package
---@param n CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.RemoveNode(n) end

function CS.System.Xml.Linq.XContainer.RemoveNodes() end

---@private
function CS.System.Xml.Linq.XContainer.RemoveNodesSkipNotify() end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XContainer.ReplaceNodes(content) end

---@package
---@param node CS.System.Xml.Linq.XNode
---@param previous CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XContainer.ValidateNode(node, previous) end

---@package
---@param s string
function CS.System.Xml.Linq.XContainer.ValidateString(s) end

---@package
---@param writer CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XContainer.WriteContentTo(writer) end

---@package
---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XContainer.WriteContentToAsync(writer, cancellationToken) end

---@class CS.System.Xml.Linq.XDocument: CS.System.Xml.Linq.XContainer
---@field Declaration CS.System.Xml.Linq.XDeclaration
---@field DocumentType CS.System.Xml.Linq.XDocumentType
---@field NodeType CS.System.Xml.XmlNodeType
---@field Root CS.System.Xml.Linq.XElement
---@field private _declaration CS.System.Xml.Linq.XDeclaration
---@overload fun(): CS.System.Xml.Linq.XDocument
---@overload fun(...: any): CS.System.Xml.Linq.XDocument
---@overload fun(other: CS.System.Xml.Linq.XDocument): CS.System.Xml.Linq.XDocument
---@overload fun(declaration: CS.System.Xml.Linq.XDeclaration, ...: any): CS.System.Xml.Linq.XDocument
CS.System.Xml.Linq.XDocument = {}

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XDocument.AddAttribute(a) end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XDocument.AddAttributeSkipNotify(a) end

---@package
---@return CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XDocument.CloneNode() end

---@package
---@param node CS.System.Xml.Linq.XNode
---@return boolean
function CS.System.Xml.Linq.XDocument.DeepEquals(node) end

---@package
---@return integer
function CS.System.Xml.Linq.XDocument.GetDeepHashCode() end

---@private
---@param reader CS.System.Xml.XmlReader
---@param options CS.System.Xml.Linq.LoadOptions
---@return CS.System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.InitLoad(reader, options) end

---@async
---@param stream CS.System.IO.Stream
---@param options CS.System.Xml.Linq.LoadOptions
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XDocument>
---@overload fun(textReader: CS.System.IO.TextReader, options: CS.System.Xml.Linq.LoadOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XDocument>
---@overload fun(reader: CS.System.Xml.XmlReader, options: CS.System.Xml.Linq.LoadOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XDocument>
function CS.System.Xml.Linq.XDocument.LoadAsync(stream, options, cancellationToken) end

---@private
---@async
---@param reader CS.System.Xml.XmlReader
---@param options CS.System.Xml.Linq.LoadOptions
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XDocument>
function CS.System.Xml.Linq.XDocument.LoadAsyncInternal(reader, options, cancellationToken) end

---@param text string
---@return CS.System.Xml.Linq.XDocument
---@overload fun(text: string, options: CS.System.Xml.Linq.LoadOptions): CS.System.Xml.Linq.XDocument
function CS.System.Xml.Linq.XDocument.Parse(text) end

---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
---@overload fun(stream: CS.System.IO.Stream, options: CS.System.Xml.Linq.SaveOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task
---@overload fun(textWriter: CS.System.IO.TextWriter, options: CS.System.Xml.Linq.SaveOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.SaveAsync(writer, cancellationToken) end

---@private
---@param previous CS.System.Xml.Linq.XNode
---@param allowBefore CS.System.Xml.XmlNodeType
---@param allowAfter CS.System.Xml.XmlNodeType
function CS.System.Xml.Linq.XDocument.ValidateDocument(previous, allowBefore, allowAfter) end

---@package
---@param node CS.System.Xml.Linq.XNode
---@param previous CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XDocument.ValidateNode(node, previous) end

---@package
---@param s string
function CS.System.Xml.Linq.XDocument.ValidateString(s) end

---@param writer CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XDocument.WriteTo(writer) end

---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.WriteToAsync(writer, cancellationToken) end

---@private
---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XDocument.WriteToAsyncInternal(writer, cancellationToken) end

---@private
---@generic T
---@param generic0 userdata
---@return T
function CS.System.Xml.Linq.XDocument.GetFirstNode(generic0) end

---@class CS.System.Xml.Linq.XElement: CS.System.Xml.Linq.XContainer
---@field EmptySequence fun(): CS.System.Xml.Linq.XElement
---@field FirstAttribute CS.System.Xml.Linq.XAttribute
---@field HasAttributes boolean
---@field HasElements boolean
---@field IsEmpty boolean
---@field LastAttribute CS.System.Xml.Linq.XAttribute
---@field Name CS.System.Xml.Linq.XName
---@field NodeType CS.System.Xml.XmlNodeType
---@field Value string
---@field package lastAttr CS.System.Xml.Linq.XAttribute
---@field package name CS.System.Xml.Linq.XName
---@overload fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): CS.System.Xml.Linq.XElement
---@overload fun(other: CS.System.Xml.Linq.XElement): CS.System.Xml.Linq.XElement
---@overload fun(other: CS.System.Xml.Linq.XStreamingElement): CS.System.Xml.Linq.XElement
---@overload fun(r: CS.System.Xml.XmlReader): CS.System.Xml.Linq.XElement
---@overload fun(_: CS.System.Xml.Linq.XElement.AsyncConstructionSentry): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName, content: any): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName, ...: any): CS.System.Xml.Linq.XElement
---@overload fun(r: CS.System.Xml.XmlReader, o: CS.System.Xml.Linq.LoadOptions): CS.System.Xml.Linq.XElement
CS.System.Xml.Linq.XElement = {}

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AddAttribute(a) end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AddAttributeSkipNotify(a) end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.AncestorsAndSelf() end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AppendAttribute(a) end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.AppendAttributeSkipNotify(a) end

---@param name CS.System.Xml.Linq.XName
---@return CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.Attribute(name) end

---@return fun(): CS.System.Xml.Linq.XAttribute
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.Attributes() end

---@private
---@param e CS.System.Xml.Linq.XElement
---@return boolean
function CS.System.Xml.Linq.XElement.AttributesEqual(e) end

---@package
---@return CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XElement.CloneNode() end

---@package
---@async
---@param r CS.System.Xml.XmlReader
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.CreateAsync(r, cancellationToken) end

---@package
---@param node CS.System.Xml.Linq.XNode
---@return boolean
function CS.System.Xml.Linq.XElement.DeepEquals(node) end

---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XElement.DescendantNodesAndSelf() end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.DescendantsAndSelf() end

---@private
---@param name CS.System.Xml.Linq.XName
---@return fun(): CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.GetAttributes(name) end

---@package
---@return integer
function CS.System.Xml.Linq.XElement.GetDeepHashCode() end

---@return CS.System.Xml.Linq.XNamespace
function CS.System.Xml.Linq.XElement.GetDefaultNamespace() end

---@param prefix string
---@return CS.System.Xml.Linq.XNamespace
function CS.System.Xml.Linq.XElement.GetNamespaceOfPrefix(prefix) end

---@private
---@param prefix string
---@param outOfScope CS.System.Xml.Linq.XElement
---@return string
function CS.System.Xml.Linq.XElement.GetNamespaceOfPrefixInScope(prefix, outOfScope) end

---@param ns CS.System.Xml.Linq.XNamespace
---@return string
function CS.System.Xml.Linq.XElement.GetPrefixOfNamespace(ns) end

---@private
---@return CS.System.Xml.Schema.XmlSchema
function CS.System.Xml.Linq.XElement.GetSchema() end

---@async
---@param stream CS.System.IO.Stream
---@param options CS.System.Xml.Linq.LoadOptions
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XElement>
---@overload fun(textReader: CS.System.IO.TextReader, options: CS.System.Xml.Linq.LoadOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XElement>
---@overload fun(reader: CS.System.Xml.XmlReader, options: CS.System.Xml.Linq.LoadOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.LoadAsync(stream, options, cancellationToken) end

---@private
---@async
---@param reader CS.System.Xml.XmlReader
---@param options CS.System.Xml.Linq.LoadOptions
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XElement>
function CS.System.Xml.Linq.XElement.LoadAsyncInternal(reader, options, cancellationToken) end

---@param text string
---@return CS.System.Xml.Linq.XElement
---@overload fun(text: string, options: CS.System.Xml.Linq.LoadOptions): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XElement.Parse(text) end

---@private
---@param r CS.System.Xml.XmlReader
---@param o CS.System.Xml.Linq.LoadOptions
function CS.System.Xml.Linq.XElement.ReadElementFrom(r, o) end

---@private
---@async
---@param r CS.System.Xml.XmlReader
---@param o CS.System.Xml.Linq.LoadOptions
---@param cancellationTokentoken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.ReadElementFromAsync(r, o, cancellationTokentoken) end

---@private
---@param r CS.System.Xml.XmlReader
---@param o CS.System.Xml.Linq.LoadOptions
function CS.System.Xml.Linq.XElement.ReadElementFromImpl(r, o) end

---@private
---@param reader CS.System.Xml.XmlReader
function CS.System.Xml.Linq.XElement.ReadXml(reader) end

function CS.System.Xml.Linq.XElement.RemoveAll() end

---@package
---@param a CS.System.Xml.Linq.XAttribute
function CS.System.Xml.Linq.XElement.RemoveAttribute(a) end

function CS.System.Xml.Linq.XElement.RemoveAttributes() end

---@private
function CS.System.Xml.Linq.XElement.RemoveAttributesSkipNotify() end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XElement.ReplaceAll(content) end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XElement.ReplaceAttributes(content) end

---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
---@overload fun(stream: CS.System.IO.Stream, options: CS.System.Xml.Linq.SaveOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task
---@overload fun(textWriter: CS.System.IO.TextWriter, options: CS.System.Xml.Linq.SaveOptions, cancellationToken: CS.System.Threading.CancellationToken): CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.SaveAsync(writer, cancellationToken) end

---@private
---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.SaveAsyncInternal(writer, cancellationToken) end

---@param name CS.System.Xml.Linq.XName
---@param value any
function CS.System.Xml.Linq.XElement.SetAttributeValue(name, value) end

---@param name CS.System.Xml.Linq.XName
---@param value any
function CS.System.Xml.Linq.XElement.SetElementValue(name, value) end

---@package
---@param lineNumber integer
---@param linePosition integer
function CS.System.Xml.Linq.XElement.SetEndElementLineInfo(lineNumber, linePosition) end

---@param value any
function CS.System.Xml.Linq.XElement.SetValue(value) end

---@package
---@param node CS.System.Xml.Linq.XNode
---@param previous CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XElement.ValidateNode(node, previous) end

---@param writer CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XElement.WriteTo(writer) end

---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XElement.WriteToAsync(writer, cancellationToken) end

---@private
---@param writer CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XElement.WriteXml(writer) end

---@class CS.System.Xml.Linq.XName
---@field LocalName string
---@field Namespace CS.System.Xml.Linq.XNamespace
---@field NamespaceName string
---@field private _hashCode integer
---@field private _localName string
---@field private _ns CS.System.Xml.Linq.XNamespace
---@overload fun(ns: CS.System.Xml.Linq.XNamespace, localName: string): CS.System.Xml.Linq.XName
CS.System.Xml.Linq.XName = {}

---@param obj any
---@return boolean
---@overload fun(other: CS.System.Xml.Linq.XName): boolean
function CS.System.Xml.Linq.XName.Equals(obj) end

---@param expandedName string
---@return CS.System.Xml.Linq.XName
---@overload fun(localName: string, namespaceName: string): CS.System.Xml.Linq.XName
function CS.System.Xml.Linq.XName.Get(expandedName) end

---@return integer
function CS.System.Xml.Linq.XName.GetHashCode() end

---@private
---@param info CS.System.Runtime.Serialization.SerializationInfo
---@param context CS.System.Runtime.Serialization.StreamingContext
function CS.System.Xml.Linq.XName.GetObjectData(info, context) end

---@return string
function CS.System.Xml.Linq.XName.ToString() end

---@class CS.System.Xml.Linq.XNode: CS.System.Xml.Linq.XObject
---@field DocumentOrderComparer CS.System.Xml.Linq.XNodeDocumentOrderComparer
---@field EqualityComparer CS.System.Xml.Linq.XNodeEqualityComparer
---@field NextNode CS.System.Xml.Linq.XNode
---@field PreviousNode CS.System.Xml.Linq.XNode
---@field package next CS.System.Xml.Linq.XNode
---@field private s_documentOrderComparer CS.System.Xml.Linq.XNodeDocumentOrderComparer
---@field private s_equalityComparer CS.System.Xml.Linq.XNodeEqualityComparer
CS.System.Xml.Linq.XNode = {}

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XNode.AddAfterSelf(content) end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XNode.AddBeforeSelf(content) end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.Ancestors() end

---@package
---@param sb CS.System.Text.StringBuilder
function CS.System.Xml.Linq.XNode.AppendText(sb) end

---@package
---@return CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.CloneNode() end

---@param n1 CS.System.Xml.Linq.XNode
---@param n2 CS.System.Xml.Linq.XNode
---@return integer
function CS.System.Xml.Linq.XNode.CompareDocumentOrder(n1, n2) end

---@return CS.System.Xml.XmlReader
---@overload fun(readerOptions: CS.System.Xml.Linq.ReaderOptions): CS.System.Xml.XmlReader
function CS.System.Xml.Linq.XNode.CreateReader() end

---@package
---@param node CS.System.Xml.Linq.XNode
---@return boolean
---@overload fun(n1: CS.System.Xml.Linq.XNode, n2: CS.System.Xml.Linq.XNode): boolean
function CS.System.Xml.Linq.XNode.DeepEquals(node) end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.ElementsAfterSelf() end

---@return fun(): CS.System.Xml.Linq.XElement
---@overload fun(name: CS.System.Xml.Linq.XName): fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.ElementsBeforeSelf() end

---@package
---@param name CS.System.Xml.Linq.XName
---@param self boolean
---@return fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.GetAncestors(name, self) end

---@package
---@return integer
function CS.System.Xml.Linq.XNode.GetDeepHashCode() end

---@private
---@param name CS.System.Xml.Linq.XName
---@return fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.GetElementsAfterSelf(name) end

---@private
---@param name CS.System.Xml.Linq.XName
---@return fun(): CS.System.Xml.Linq.XElement
function CS.System.Xml.Linq.XNode.GetElementsBeforeSelf(name) end

---@package
---@param o CS.System.Xml.Linq.LoadOptions
---@return CS.System.Xml.XmlReaderSettings
function CS.System.Xml.Linq.XNode.GetXmlReaderSettings(o) end

---@private
---@param o CS.System.Xml.Linq.SaveOptions
---@return string
function CS.System.Xml.Linq.XNode.GetXmlString(o) end

---@package
---@param o CS.System.Xml.Linq.SaveOptions
---@return CS.System.Xml.XmlWriterSettings
function CS.System.Xml.Linq.XNode.GetXmlWriterSettings(o) end

---@param node CS.System.Xml.Linq.XNode
---@return boolean
function CS.System.Xml.Linq.XNode.IsAfter(node) end

---@param node CS.System.Xml.Linq.XNode
---@return boolean
function CS.System.Xml.Linq.XNode.IsBefore(node) end

---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.NodesAfterSelf() end

---@return fun(): CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.NodesBeforeSelf() end

---@param reader CS.System.Xml.XmlReader
---@return CS.System.Xml.Linq.XNode
function CS.System.Xml.Linq.XNode.ReadFrom(reader) end

---@async
---@param reader CS.System.Xml.XmlReader
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.ReadFromAsync(reader, cancellationToken) end

---@private
---@async
---@param reader CS.System.Xml.XmlReader
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task<CS.System.Xml.Linq.XNode>
function CS.System.Xml.Linq.XNode.ReadFromAsyncInternal(reader, cancellationToken) end

function CS.System.Xml.Linq.XNode.Remove() end

---@param content any
---@overload fun(...: any)
function CS.System.Xml.Linq.XNode.ReplaceWith(content) end

---@return string
---@overload fun(options: CS.System.Xml.Linq.SaveOptions): string
function CS.System.Xml.Linq.XNode.ToString() end

---@param writer CS.System.Xml.XmlWriter
function CS.System.Xml.Linq.XNode.WriteTo(writer) end

---@async
---@param writer CS.System.Xml.XmlWriter
---@param cancellationToken CS.System.Threading.CancellationToken
---@return CS.System.Threading.Tasks.Task
function CS.System.Xml.Linq.XNode.WriteToAsync(writer, cancellationToken) end

---@class CS.System.Xml.Linq.XObject
---@field BaseUri string
---@field Document CS.System.Xml.Linq.XDocument
---@field package HasBaseUri boolean
---@field NodeType CS.System.Xml.XmlNodeType
---@field Parent CS.System.Xml.Linq.XElement
---@field private ["System.Xml.IXmlLineInfo.LineNumber"] integer
---@field private ["System.Xml.IXmlLineInfo.LinePosition"] integer
---@field package annotations any
---@field package parent CS.System.Xml.Linq.XContainer
---@field Changed CS.EventFacade<fun(sender: any, e: CS.System.Xml.Linq.XObjectChangeEventArgs)>
---@field Changing CS.EventFacade<fun(sender: any, e: CS.System.Xml.Linq.XObjectChangeEventArgs)>
CS.System.Xml.Linq.XObject = {}

---@param annotation any
function CS.System.Xml.Linq.XObject.AddAnnotation(annotation) end

---@param type CS.System.Type
---@return any
function CS.System.Xml.Linq.XObject.Annotation(type) end

---@private
---@param type CS.System.Type
---@return any
function CS.System.Xml.Linq.XObject.AnnotationForSealedType(type) end

---@param type CS.System.Type
---@return fun(): any
function CS.System.Xml.Linq.XObject.Annotations(type) end

---@private
---@param type CS.System.Type
---@return fun(): any
function CS.System.Xml.Linq.XObject.AnnotationsIterator(type) end

---@package
---@return CS.System.Xml.Linq.SaveOptions
function CS.System.Xml.Linq.XObject.GetSaveOptionsFromAnnotations() end

---@private
---@return boolean
function CS.System.Xml.Linq.XObject.HasLineInfo() end

---@package
---@param sender any
---@param e CS.System.Xml.Linq.XObjectChangeEventArgs
---@return boolean
function CS.System.Xml.Linq.XObject.NotifyChanged(sender, e) end

---@package
---@param sender any
---@param e CS.System.Xml.Linq.XObjectChangeEventArgs
---@return boolean
function CS.System.Xml.Linq.XObject.NotifyChanging(sender, e) end

---@param type CS.System.Type
function CS.System.Xml.Linq.XObject.RemoveAnnotations(type) end

---@package
---@param baseUri string
function CS.System.Xml.Linq.XObject.SetBaseUri(baseUri) end

---@package
---@param lineNumber integer
---@param linePosition integer
function CS.System.Xml.Linq.XObject.SetLineInfo(lineNumber, linePosition) end

---@package
---@return boolean
function CS.System.Xml.Linq.XObject.SkipNotify() end
