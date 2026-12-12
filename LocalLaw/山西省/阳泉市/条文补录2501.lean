import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《阳泉市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f3b7017fd8d053a81d43
原文节选
第八条（节选）　报刊、广播、电视、网络等新闻媒体应当积极开展农村自建房屋的宣传工作。
办理程度核对
-/
def check_853157b2be41_8 : Rule := ⟨"报刊、广播、电视、网络等新闻媒体", .quality, "积极", "开展农村自建房屋的宣传工作"⟩
theorem rule_853157b2be41_8 (e : Evidence) :
    review check_853157b2be41_8 e = .met ↔ fulfilled check_853157b2be41_8 e :=
  met_iff check_853157b2be41_8 e
example : tests check_853157b2be41_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十三条（节选）　已建成的工业园区，应当逐步开展以节约用水为重点的转型升级和循环化改造，
办理程度核对
-/
def check_f00cbfab531b_33 : Rule := ⟨"已建成的工业园区，", .quality, "逐步", "开展以节约用水为重点的转型升级和循环化改造"⟩
theorem rule_f00cbfab531b_33 (e : Evidence) :
    review check_f00cbfab531b_33 e = .met ↔ fulfilled check_f00cbfab531b_33 e :=
  met_iff check_f00cbfab531b_33 e
example : tests check_f00cbfab531b_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199614c1a0199802c38825bb0
原文节选
第三十五条（节选）　园林绿化、景观环境、环境卫生、道路清扫等用水，应当优先使用雨水和符合水质要求的再生水。
行动优先性核对
-/
def check_f00cbfab531b_35 : Rule := ⟨"园林绿化、景观环境、环境卫生、道路清扫等用水，", .priority, "优先", "使用雨水和符合水质要求的再生水"⟩
theorem rule_f00cbfab531b_35 (e : Evidence) :
    review check_f00cbfab531b_35 e = .met ↔ fulfilled check_f00cbfab531b_35 e :=
  met_iff check_f00cbfab531b_35 e
example : tests check_f00cbfab531b_35 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十条（节选）　从事矿山开采、房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等易产生扬尘污染的施工单位，应当依法采取有效的防尘降尘措施，
行动合法性核对
-/
def check_e7df511470a1_20 : Rule := ⟨"从事矿山开采、房屋建筑、市政基础设施建设、河道整治以及建筑物拆除等易产生扬尘污染的施工单位，", .lawful, "依法", "采取有效的防尘降尘措施"⟩
theorem rule_e7df511470a1_20 (e : Evidence) :
    review check_e7df511470a1_20 e = .met ↔ fulfilled check_e7df511470a1_20 e :=
  met_iff check_e7df511470a1_20 e
example : tests check_e7df511470a1_20 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1819d5eda1eeb
原文节选
第二十八条（节选）　市人民政府交通运输、生态环境主管部门应当依法加强对机动车维修的监督管理。
行动合法性核对
-/
def check_e7df511470a1_28 : Rule := ⟨"市人民政府交通运输、生态环境主管部门", .lawful, "依法", "加强对机动车维修的监督管理"⟩
theorem rule_e7df511470a1_28 (e : Evidence) :
    review check_e7df511470a1_28 e = .met ↔ fulfilled check_e7df511470a1_28 e :=
  met_iff check_e7df511470a1_28 e
example : tests check_e7df511470a1_28 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阳泉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0191360341b52dd6
原文节选
第四十六条（节选）　对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人应当依法予以配合。
行动合法性核对
-/
def check_464a96bedbd1_46 : Rule := ⟨"对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_464a96bedbd1_46 (e : Evidence) :
    review check_464a96bedbd1_46 e = .met ↔ fulfilled check_464a96bedbd1_46 e :=
  met_iff check_464a96bedbd1_46 e
example : tests check_464a96bedbd1_46 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
