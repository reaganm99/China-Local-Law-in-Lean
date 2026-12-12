import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《运城市关圣文化建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281990755a6c
原文节选
第十三条（节选）　在关圣文化建筑群拍摄电影、电视剧（片）、录像的，应当依法办理相关手续，
行动合法性核对
-/
def check_4be78726363f_13 : Rule := ⟨"在关圣文化建筑群拍摄电影、电视剧（片）、录像的，", .lawful, "依法", "办理相关手续"⟩
theorem rule_4be78726363f_13 (e : Evidence) :
    review check_4be78726363f_13 e = .met ↔ fulfilled check_4be78726363f_13 e :=
  met_iff check_4be78726363f_13 e
example : tests check_4be78726363f_13 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市农村环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a181b436841fef
原文节选
第十八条（节选）　各类规模畜禽养殖场、养殖小区应当按规定配备粪污处理设施，
行动与明示依据核对
-/
def check_d49ce57f65e5_18 : Rule := ⟨"各类规模畜禽养殖场、养殖小区", .reference, "按规定", "配备粪污处理设施"⟩
theorem rule_d49ce57f65e5_18 (e : Evidence) :
    review check_d49ce57f65e5_18 e = .met ↔ fulfilled check_d49ce57f65e5_18 e :=
  met_iff check_d49ce57f65e5_18 e
example : tests check_d49ce57f65e5_18 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市古堆泉水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018831b48c454f75
原文节选
第十三条（节选）　古堆泉水资源的开发利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_a5a2842ebe55_13 : Rule := ⟨"古堆泉水资源的开发利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_a5a2842ebe55_13 (e : Evidence) :
    review check_a5a2842ebe55_13 e = .met ↔ fulfilled check_a5a2842ebe55_13 e :=
  met_iff check_a5a2842ebe55_13 e
example : tests check_a5a2842ebe55_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十七条（节选）　市人民政府和流域内县（市、区）人民政府应当优先支持城镇、农村生活污水处理项目。
行动优先性核对
-/
def check_9e1b5bf1216a_17 : Rule := ⟨"市人民政府和流域内县（市、区）人民政府", .priority, "优先", "支持城镇、农村生活污水处理项目"⟩
theorem rule_9e1b5bf1216a_17 (e : Evidence) :
    review check_9e1b5bf1216a_17 e = .met ↔ fulfilled check_9e1b5bf1216a_17 e :=
  met_iff check_9e1b5bf1216a_17 e
example : tests check_9e1b5bf1216a_17 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第十条（节选）　车站、机场、客运码头等场所安装的自动扶梯和自动人行道，应当按照国家规定选用符合标准的公共交通型电梯。
行动与明示依据核对
-/
def check_06d3b005f081_10 : Rule := ⟨"车站、机场、客运码头等场所安装的自动扶梯和自动人行道，", .reference, "按照国家规定", "选用符合标准的公共交通型电梯"⟩
theorem rule_06d3b005f081_10 (e : Evidence) :
    review check_06d3b005f081_10 e = .met ↔ fulfilled check_06d3b005f081_10 e :=
  met_iff check_06d3b005f081_10 e
example : tests check_06d3b005f081_10 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
