import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《滨州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190ca217b1755af
原文节选
第八十一条（节选）　为了维护法制统一和适应改革发展需要，有下列情形之一的，市人民代表大会常务委员会应当组织地方性法规清理：（一）上位法制定、修改或者废止后，地方性法规与上位法不一致的；（二）全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的；（三）国家政策发生重大调整或者管理体制、管理事项发生重大变化的；（四）地方性法规实施的客观条件发生重大变化的；（五）其他需要清理的情形。
列举情形择一核对
-/
def check_de3dc0281809_81 : Rule := ⟨"为了维护法制统一和适应改革发展需要，有", "下列情形之一的，市人民代表大会常务委员会应当组织地方性法规清理",
    "上位法制定、修改或者废止后，地方性法规与上位法不一致的", "全国人民代表大会常务委员会、国务院、省人民代表大会常务委员会要求进行清理的", ["国家政策发生重大调整或者管理体制、管理事项发生重大变化的", "地方性法规实施的客观条件发生重大变化的", "其他需要清理的情形"], some "其他需要清理的情形"⟩
theorem rule_de3dc0281809_81 (e : Evidence) :
    review check_de3dc0281809_81 e = .triggered ↔ hit check_de3dc0281809_81 e :=
  hit_iff check_de3dc0281809_81 e
example : tests check_de3dc0281809_81 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .triggered, .pending, .pending] := by rfl

/- 《滨州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ceb557012
原文节选
第三十六条（节选）　有下列情形之一的，由上级人民政府或者有关主管部门依据职权责令改正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分：（一）对城乡规划的领导、监管不力，造成重大损失或者严重社会影响的；（二）依法应当组织编制城乡规划而未组织编制的；（三）违反法定权限和程序组织编制、审批或者修改城乡规划的。
列举情形择一核对
-/
def check_0c9ba6bfcf7f_36 : Rule := ⟨"有", "下列情形之一的，由上级人民政府或者有关主管部门依据职权责令改正，通报批评；对有关人民政府负责人和其他直接责任人员依法给予处分",
    "对城乡规划的领导、监管不力，造成重大损失或者严重社会影响的", "依法应当组织编制城乡规划而未组织编制的", ["违反法定权限和程序组织编制、审批或者修改城乡规划的"], none⟩
theorem rule_0c9ba6bfcf7f_36 (e : Evidence) :
    review check_0c9ba6bfcf7f_36 e = .triggered ↔ hit check_0c9ba6bfcf7f_36 e :=
  hit_iff check_0c9ba6bfcf7f_36 e
example : tests check_0c9ba6bfcf7f_36 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
