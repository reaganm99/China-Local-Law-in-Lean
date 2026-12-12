import Std

/- 《上海市实施《中华人民共和国国家通用语言文字法》办法》
上海市人民代表大会常务委员会 · 索引公布日 2005-12-29
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fed3d34006
-/

namespace LocalLaw.«上海市».«上海市实施《中华人民共和国国家通用语言文字法》办法»

/- 原文
第九条　依照本办法第八条规定以普通话为基本用语的，遇有下列情形，可以使用方言：
（一）国家机关工作人员执行公务和出版、教学、研究中确需使用方言的，以及戏曲、影视等艺术形式需要使用方言的；
（二）广播电台、电视台的播音、主持，经市广播电视行政管理部门批准使用方言的。
-/

/- 适用第八条时的电台、电视台播音和主持。电台、电视台播音或主持使用方言须经市广播电视行政管理部门批准。 -/
def broadcastDialectException (usesMandarinByDefault isBroadcastOrHosting cityAuthorityApproved : Bool) : Bool :=
  usesMandarinByDefault && isBroadcastOrHosting && cityAuthorityApproved

theorem broadcastDialectException_of_approval :
    broadcastDialectException true true true = true := rfl

example : broadcastDialectException true true true = true := rfl
example : broadcastDialectException true true false = false := rfl

/- 原文
第十二条　繁体字、异体字的保留或者使用，应当符合《中华人民共和国国家通用语言文字法》的有关规定。
题词和招牌中的手书字，提倡使用规范汉字。
法人和其他组织的名称牌中含有手书繁体字、异体字的，应当在适当的位置配放规范汉字书写的名称牌。
-/

/- 法人和其他组织的名称牌。法人或者其他组织的名称牌含手书繁体字或异体字的，应在适当位置配放规范汉字书写的名称牌。 -/
def standardNameplateRequired (isOrganizationNameplate hasHandwrittenTraditional hasHandwrittenVariant : Bool) : Bool :=
  isOrganizationNameplate && (hasHandwrittenTraditional || hasHandwrittenVariant)

theorem standardNameplateRequired_of_either_form (traditional variant : Bool)
    (h : traditional || variant = true) :
    standardNameplateRequired true traditional variant = true := by
  simpa [standardNameplateRequired] using h

example : standardNameplateRequired true false true = true := rfl
example : standardNameplateRequired true false false = false := rfl
example : standardNameplateRequired false true false = false := rfl

end LocalLaw.«上海市».«上海市实施《中华人民共和国国家通用语言文字法》办法»
