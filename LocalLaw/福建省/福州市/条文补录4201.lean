import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《福州市物业管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979fdff379088c
原文节选
第四十一条（节选）　在物业服务区域内，物业服务企业或者业主委员会发现有下列违法行为之一的，应当及时劝阻制止；对不听劝阻的，物业服务企业或者业主委员会应当及时向有关部门书面报告：（一）违法建设、擅自改变建筑物及其配套设施（含架空层、地下停车场、幼儿园、共有绿地等）使用功能的；（二）擅自拆改房屋结构的；（三）擅自占用公共消防通道的；（四）未取得营业执照或者许可证从事经营活动的；（五）破坏小区园林绿化的；（六）商业经营、文化娱乐场所超标排放噪声、废气和废水的。
列举行为择一核对
-/
def check_e2cc5eec283e_41 : Rule := ⟨"在物业服务区域内，物业服务企业或者业主委员会发现有", "下列违法行为之一的，应当及时劝阻制止；对不听劝阻的，物业服务企业或者业主委员会应当及时向有关部门书面报告",
    "违法建设、擅自改变建筑物及其配套设施（含架空层、地下停车场、幼儿园、共有绿地等）使用功能的", "擅自拆改房屋结构的", ["擅自占用公共消防通道的", "未取得营业执照或者许可证从事经营活动的", "破坏小区园林绿化的", "商业经营、文化娱乐场所超标排放噪声、废气和废水的"], none⟩
theorem rule_e2cc5eec283e_41 (e : Evidence) :
    review check_e2cc5eec283e_41 e = .triggered ↔ hit check_e2cc5eec283e_41 e :=
  hit_iff check_e2cc5eec283e_41 e
example : tests check_e2cc5eec283e_41 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
