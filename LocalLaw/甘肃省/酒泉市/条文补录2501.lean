import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第六条（节选）　编制立法规划和年度立法计划，应当认真研究代表议案和建议，
办理程度核对
-/
def check_c3732a083d8c_6 : Rule := ⟨"编制立法规划和年度立法计划，", .quality, "认真", "研究代表议案和建议"⟩
theorem rule_c3732a083d8c_6 (e : Evidence) :
    review check_c3732a083d8c_6 e = .met ↔ fulfilled check_c3732a083d8c_6 e :=
  met_iff check_c3732a083d8c_6 e
example : tests check_c3732a083d8c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff80818191d44d820191d4806dc40294
原文节选
第九条（节选）　市人民代表大会有关专门委员会和常务委员会法制工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_c3732a083d8c_9 : Rule := ⟨"市人民代表大会有关专门委员会和常务委员会法制工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_c3732a083d8c_9 (e : Evidence) :
    review check_c3732a083d8c_9 e = .met ↔ fulfilled check_c3732a083d8c_9 e :=
  met_iff check_c3732a083d8c_9 e
example : tests check_c3732a083d8c_9 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第七条（节选）　机关、企业、事业单位和其他组织应当充分利用新闻媒体等媒介，
办理程度核对
-/
def check_bd3a2edd12a5_7 : Rule := ⟨"机关、企业、事业单位和其他组织", .quality, "充分", "利用新闻媒体等媒介"⟩
theorem rule_bd3a2edd12a5_7 (e : Evidence) :
    review check_bd3a2edd12a5_7 e = .met ↔ fulfilled check_bd3a2edd12a5_7 e :=
  met_iff check_bd3a2edd12a5_7 e
example : tests check_bd3a2edd12a5_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十四条（节选）　城市绿化设计应当充分考虑水资源的时空分布和承载能力，
办理程度核对
-/
def check_bd3a2edd12a5_14 : Rule := ⟨"城市绿化设计", .quality, "充分", "考虑水资源的时空分布和承载能力"⟩
theorem rule_bd3a2edd12a5_14 (e : Evidence) :
    review check_bd3a2edd12a5_14 e = .met ↔ fulfilled check_bd3a2edd12a5_14 e :=
  met_iff check_bd3a2edd12a5_14 e
example : tests check_bd3a2edd12a5_14 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056b1909d73e7
原文节选
第十七条（节选）　工程建设项目的附属城市绿地，依照相关法律、法规规定需要办理建设工程规划许可证的，建设单位应当依法申请办理，
行动合法性核对
-/
def check_bd3a2edd12a5_17 : Rule := ⟨"工程建设项目的附属城市绿地，依照相关法律、法规规定需要办理建设工程规划许可证的，建设单位", .lawful, "依法", "申请办理"⟩
theorem rule_bd3a2edd12a5_17 (e : Evidence) :
    review check_bd3a2edd12a5_17 e = .met ↔ fulfilled check_bd3a2edd12a5_17 e :=
  met_iff check_bd3a2edd12a5_17 e
example : tests check_bd3a2edd12a5_17 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d44a320191d47a8c380293
原文节选
第六条（节选）　公民应当积极支持和参与文明行为促进工作，
办理程度核对
-/
def check_59343dd7948c_6 : Rule := ⟨"公民", .quality, "积极", "支持和参与文明行为促进工作"⟩
theorem rule_59343dd7948c_6 (e : Evidence) :
    review check_59343dd7948c_6 e = .met ↔ fulfilled check_59343dd7948c_6 e :=
  met_iff check_59343dd7948c_6 e
example : tests check_59343dd7948c_6 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056b45e80324c
原文节选
第七条（节选）　报刊、广播、电视、互联网等媒体应当积极开展电动车管理法律、法规和电动车产品质量安全、道路交通安全、消防安全的公益宣传。
办理程度核对
-/
def check_dd769864939c_7 : Rule := ⟨"报刊、广播、电视、互联网等媒体", .quality, "积极", "开展电动车管理法律、法规和电动车产品质量安全、道路交通安全、消防安全的公益宣传"⟩
theorem rule_dd769864939c_7 (e : Evidence) :
    review check_dd769864939c_7 e = .met ↔ fulfilled check_dd769864939c_7 e :=
  met_iff check_dd769864939c_7 e
example : tests check_dd769864939c_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市锁阳城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056af625f31e4
原文节选
第十四条（节选）　锁阳城遗址的文物保护工程应当依法进行招标，
行动合法性核对
-/
def check_a9636c9b0856_14 : Rule := ⟨"锁阳城遗址的文物保护工程", .lawful, "依法", "进行招标"⟩
theorem rule_a9636c9b0856_14 (e : Evidence) :
    review check_a9636c9b0856_14 e = .met ↔ fulfilled check_a9636c9b0856_14 e :=
  met_iff check_a9636c9b0856_14 e
example : tests check_a9636c9b0856_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《酒泉市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056ad96c57377
原文节选
第九条（节选）　市、县（市、区）人民政府编制国民经济和社会发展规划、生态保护与建设规划、国土空间规划等综合规划，应当优先考虑饮用水水源地保护。
行动优先性核对
-/
def check_0d34ae0a35ec_9 : Rule := ⟨"市、县（市、区）人民政府编制国民经济和社会发展规划、生态保护与建设规划、国土空间规划等综合规划，", .priority, "优先", "考虑饮用水水源地保护"⟩
theorem rule_0d34ae0a35ec_9 (e : Evidence) :
    review check_0d34ae0a35ec_9 e = .met ↔ fulfilled check_0d34ae0a35ec_9 e :=
  met_iff check_0d34ae0a35ec_9 e
example : tests check_0d34ae0a35ec_9 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
