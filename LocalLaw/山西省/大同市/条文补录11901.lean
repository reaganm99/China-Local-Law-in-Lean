import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《大同市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194073cbbb22917
原文节选
第十条（节选）　常务委员会会议召开前，市人民代表大会专门委员会（以下简称“专门委员会”）、常务委员会工作机构应当围绕会议拟审议的议案和报告组织视察、调研、执法检查、调查，并向常务委员会提交报告。
义务中的两项关联记录
-/
def check_37b178b023ed_10 : Rule :=
  ⟨"常务委员会会议召开前，市人民代表大会专门委员会（以下简称“专门委员会”）、常务委员会工作机构应当围绕会议拟审议的议案和报告组织视察、调研、执法检查、调查，并向常务委员会提交报告。", .duty, "围绕会议拟审议的议案和报告组织视察、调研、执法检查、调查", "向常务委员会提交报告"⟩
theorem rule_37b178b023ed_10 (e : Evidence)
    (hs : e.scope check_37b178b023ed_10.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_37b178b023ed_10 e = .both ↔
      e.recorded check_37b178b023ed_10.first = .yes ∧ e.recorded check_37b178b023ed_10.second = .yes :=
  complete_iff check_37b178b023ed_10 e hs hm
example : tests check_37b178b023ed_10 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《大同市人民代表大会议案，质询案，建议、批评和意见的提出和办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287071682e8b
原文节选
第三十三条（节选）　代表建议、批评和意见应当使用大会印制的专用纸按规定书面提出，一事一议，并亲笔签名。
义务中的两项关联记录
-/
def check_d7a4c312e6e7_33 : Rule :=
  ⟨"代表建议、批评和意见应当使用大会印制的专用纸按规定书面提出，一事一议，并亲笔签名。", .duty, "使用大会印制的专用纸按规定书面提出，一事一议", "亲笔签名"⟩
theorem rule_d7a4c312e6e7_33 (e : Evidence)
    (hs : e.scope check_d7a4c312e6e7_33.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_d7a4c312e6e7_33 e = .both ↔
      e.recorded check_d7a4c312e6e7_33.first = .yes ∧ e.recorded check_d7a4c312e6e7_33.second = .yes :=
  complete_iff check_d7a4c312e6e7_33 e hs hm
example : tests check_d7a4c312e6e7_33 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《大同市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019407389e4b272b
原文节选
第十八条（节选）　污水处理设施维护运营单位（以下称运营单位）应当按照国家有关规定以及维护运营合同进行维护运营，定期向社会公开有关维护运营信息，并接受相关部门和社会公众的监督。
义务中的两项关联记录
-/
def check_81893798a640_18 : Rule :=
  ⟨"污水处理设施维护运营单位（以下称运营单位）应当按照国家有关规定以及维护运营合同进行维护运营，定期向社会公开有关维护运营信息，并接受相关部门和社会公众的监督。", .duty, "按照国家有关规定以及维护运营合同进行维护运营，定期向社会公开有关维护运营信息", "接受相关部门和社会公众的监督"⟩
theorem rule_81893798a640_18 (e : Evidence)
    (hs : e.scope check_81893798a640_18.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_81893798a640_18 e = .both ↔
      e.recorded check_81893798a640_18.first = .yes ∧ e.recorded check_81893798a640_18.second = .yes :=
  complete_iff check_81893798a640_18 e hs hm
example : tests check_81893798a640_18 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
