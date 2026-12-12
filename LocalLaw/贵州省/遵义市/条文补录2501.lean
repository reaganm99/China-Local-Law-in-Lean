import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十二条（节选）　农村公路因养护作业时需要车辆、行人绕行的，应当按照规定设置绕行标志，
行动与明示依据核对
-/
def check_be816bd445be_32 : Rule := ⟨"农村公路因养护作业时需要车辆、行人绕行的，", .reference, "按照规定", "设置绕行标志"⟩
theorem rule_be816bd445be_32 (e : Evidence) :
    review check_be816bd445be_32 e = .met ↔ fulfilled check_be816bd445be_32 e :=
  met_iff check_be816bd445be_32 e
example : tests check_be816bd445be_32 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市凤凰山国家森林公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee714d1a37de
原文节选
第十六条（节选）　红花岗区、汇川区人民政府应当依法协调、处理凤凰山公园内宗教活动场所与园林、林业、文物、旅游等方面的利益关系，
行动合法性核对
-/
def check_7f17e2c29315_16 : Rule := ⟨"红花岗区、汇川区人民政府", .lawful, "依法", "协调、处理凤凰山公园内宗教活动场所与园林、林业、文物、旅游等方面的利益关系"⟩
theorem rule_7f17e2c29315_16 (e : Evidence) :
    review check_7f17e2c29315_16 e = .met ↔ fulfilled check_7f17e2c29315_16 e :=
  met_iff check_7f17e2c29315_16 e
example : tests check_7f17e2c29315_16 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第七条（节选）　国家机关、企业事业单位和其他组织应当积极参与城市文明建设工作，
办理程度核对
-/
def check_8df35d46570e_7 : Rule := ⟨"国家机关、企业事业单位和其他组织", .quality, "积极", "参与城市文明建设工作"⟩
theorem rule_8df35d46570e_7 (e : Evidence) :
    review check_8df35d46570e_7 e = .met ↔ fulfilled check_8df35d46570e_7 e :=
  met_iff check_8df35d46570e_7 e
example : tests check_8df35d46570e_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第十九条（节选）　自然资源主管部门在编制国土空间规划时，应当充分考虑饮用水水源保护的需要，
办理程度核对
-/
def check_45ea263bbe27_19 : Rule := ⟨"自然资源主管部门在编制国土空间规划时，", .quality, "充分", "考虑饮用水水源保护的需要"⟩
theorem rule_45ea263bbe27_19 (e : Evidence) :
    review check_45ea263bbe27_19 e = .met ↔ fulfilled check_45ea263bbe27_19 e :=
  met_iff check_45ea263bbe27_19 e
example : tests check_45ea263bbe27_19 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市海龙屯保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101636310fa742e12
原文节选
第六条（节选）　海龙屯保护和利用应当依法维护海龙屯保护区域内居民的合法权益。
行动合法性核对
-/
def check_8fba0bbacc4f_6 : Rule := ⟨"海龙屯保护和利用", .lawful, "依法", "维护海龙屯保护区域内居民的合法权益"⟩
theorem rule_8fba0bbacc4f_6 (e : Evidence) :
    review check_8fba0bbacc4f_6 e = .met ↔ fulfilled check_8fba0bbacc4f_6 e :=
  met_iff check_8fba0bbacc4f_6 e
example : tests check_8fba0bbacc4f_6 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《遵义市湘江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e8acb30167
原文节选
第三十六条（节选）　在湘江城区河段以及近郊河段沿河开展经营、娱乐活动的，应当切实采取有效措施，
办理程度核对
-/
def check_1c72648fcff6_36 : Rule := ⟨"在湘江城区河段以及近郊河段沿河开展经营、娱乐活动的，", .quality, "切实", "采取有效措施"⟩
theorem rule_1c72648fcff6_36 (e : Evidence) :
    review check_1c72648fcff6_36 e = .met ↔ fulfilled check_1c72648fcff6_36 e :=
  met_iff check_1c72648fcff6_36 e
example : tests check_1c72648fcff6_36 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
