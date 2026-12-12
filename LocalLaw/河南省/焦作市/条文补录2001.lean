import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《焦作市中小学校幼儿园安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a91f4333f3239
原文节选
第三十九条（节选）　学校安全事故纠纷调解组织应当提供下列服务：（一）调解学校安全事故纠纷；（二）在调解过程中进行法治宣传教育，引导当事人依法解决纠纷；（三）开展校园普法活动；（四）向学校提供校园安全事故纠纷风险隐患信息以及防范建议。
清单义务适用
-/
def check_f3cca04da104_39 : Rule := ⟨.duty, "学校安全事故纠纷调解组织应当提供下列服务：", ["调解学校安全事故纠纷", "在调解过程中进行法治宣传教育，引导当事人依法解决纠纷", "开展校园普法活动", "向学校提供校园安全事故纠纷风险隐患信息以及防范建议"]⟩
theorem rule_f3cca04da104_39 (e : Evidence) (k : Nat) (s : String)
    (h : check_f3cca04da104_39.items[k]? = some s) (a : eligible e s) :
    review check_f3cca04da104_39 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_f3cca04da104_39 e k s h a
example : tests check_f3cca04da104_39 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第三十三条（节选）　生活垃圾处理单位应当遵守下列规定：（一）配备相应的处理设施设备，并保证其正常运行和使用；（二）按照国家、省有关规定和技术标准分类处理生活垃圾；（三）不得将已经分类收集、运输的生活垃圾混合处理；（四）处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准；（五）按照有关规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据。
清单义务适用
-/
def check_a155eacb85eb_33 : Rule := ⟨.duty, "生活垃圾处理单位应当遵守下列规定：", ["配备相应的处理设施设备，并保证其正常运行和使用", "按照国家、省有关规定和技术标准分类处理生活垃圾", "不得将已经分类收集、运输的生活垃圾混合处理", "处理过程中排放的污水、废气、残渣等污染物，应当符合有关污染物排放标准", "按照有关规定安装使用监测设备，实时监测污染物的排放情况，并公开污染排放数据"]⟩
theorem rule_a155eacb85eb_33 (e : Evidence) (k : Nat) (s : String)
    (h : check_a155eacb85eb_33.items[k]? = some s) (a : eligible e s) :
    review check_a155eacb85eb_33 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a155eacb85eb_33 e k s h a
example : tests check_a155eacb85eb_33 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
