import LocalLaw.Alternatives

/- 只判断列举的情形、行为、条件或事迹中是否至少一项成立。保留完整条首和各个编号项，
同一项内的若干要件须按原文整体核实。末项明列的兜底范围需另有依据。
各项后的处理程序、裁量、处罚和责任不由“之一”推得。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Alternatives

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十八条（节选）　农牧民在村庄规划区内申请宅基地时有下列情形之一的，不予批准：（一）不符合乡镇土地利用总体规划、村庄规划的;（二）拒绝签订原有宅基地退还协议的；（三）现有宅基地面积能够满足分户需要的;（四）擅自改变土地用途的；（五）所申请的地块存在权属争议的；（六）不具备申请宅基地的其他情形。
列举情形择一核对
-/
def check_b75d8a82e50c_18 : Rule := ⟨"农牧民在村庄规划区内申请宅基地时有", "下列情形之一的，不予批准",
    "不符合乡镇土地利用总体规划、村庄规划的", "拒绝签订原有宅基地退还协议的", ["现有宅基地面积能够满足分户需要的", "擅自改变土地用途的", "所申请的地块存在权属争议的", "不具备申请宅基地的其他情形"], none⟩
theorem rule_b75d8a82e50c_18 (e : Evidence) :
    review check_b75d8a82e50c_18 e = .triggered ↔ hit check_b75d8a82e50c_18 e :=
  hit_iff check_b75d8a82e50c_18 e
example : tests check_b75d8a82e50c_18 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十条（节选）　违反本条例规定，相关行政管理部门、街道办事处、乡镇人民政府负责物业管理的主管人员和其他直接责任人员有下列情形之一的，由有权机关依法给予处分；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）接到投诉、举报后不受理、登记、处理，或者发现违法行为不予查处的；（二）未更换首次业主大会会议筹备组不符合条件的街道办事处、乡镇人民政府代表的；（三）利用职务上的便利，收受他人财物或者其他好处的。
列举情形择一核对
-/
def check_6ce3c5d2fad8_70 : Rule := ⟨"违反本条例规定，相关行政管理部门、街道办事处、乡镇人民政府负责物业管理的主管人员和其他直接责任人员有", "下列情形之一的，由有权机关依法给予处分；给当事人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任",
    "接到投诉、举报后不受理、登记、处理，或者发现违法行为不予查处的", "未更换首次业主大会会议筹备组不符合条件的街道办事处、乡镇人民政府代表的", ["利用职务上的便利，收受他人财物或者其他好处的"], none⟩
theorem rule_6ce3c5d2fad8_70 (e : Evidence) :
    review check_6ce3c5d2fad8_70 e = .triggered ↔ hit check_6ce3c5d2fad8_70 e :=
  hit_iff check_6ce3c5d2fad8_70 e
example : tests check_6ce3c5d2fad8_70 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十四条（节选）　业主委员会有下列情形之一的，由街道办事处、乡镇人民政府责令改正；拒不改正造成严重后果的，可以组织选举新的业主委员会；构成犯罪的，依法追究刑事责任：（一）阻挠、抗拒业主大会行使职权的；（二）打击、报复、诽谤、陷害有关举报人的；（三）违反法律、法规规定，严重侵害业主合法权益的。
列举情形择一核对
-/
def check_6ce3c5d2fad8_74 : Rule := ⟨"业主委员会有", "下列情形之一的，由街道办事处、乡镇人民政府责令改正；拒不改正造成严重后果的，可以组织选举新的业主委员会；构成犯罪的，依法追究刑事责任",
    "阻挠、抗拒业主大会行使职权的", "打击、报复、诽谤、陷害有关举报人的", ["违反法律、法规规定，严重侵害业主合法权益的"], none⟩
theorem rule_6ce3c5d2fad8_74 (e : Evidence) :
    review check_6ce3c5d2fad8_74 e = .triggered ↔ hit check_6ce3c5d2fad8_74 e :=
  hit_iff check_6ce3c5d2fad8_74 e
example : tests check_6ce3c5d2fad8_74 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三十一条（节选）　任何单位和个人不得擅自移植城市树木，符合下列情形之一的，经城市绿化主管部门批准方可移植：（一）严重影响居民采光、通风但通过修剪又不能解决的；（二）因城市建设、居住安全和设施安全等特殊原因确需移植的。
列举情形择一核对
-/
def check_e4e2300e5ea0_31 : Rule := ⟨"任何单位和个人不得擅自移植城市树木，符合", "下列情形之一的，经城市绿化主管部门批准方可移植",
    "严重影响居民采光、通风但通过修剪又不能解决的", "因城市建设、居住安全和设施安全等特殊原因确需移植的", [], none⟩
theorem rule_e4e2300e5ea0_31 (e : Evidence) :
    review check_e4e2300e5ea0_31 e = .triggered ↔ hit check_e4e2300e5ea0_31 e :=
  hit_iff check_e4e2300e5ea0_31 e
example : tests check_e4e2300e5ea0_31 =
    [.triggered, .triggered, .absent, .pending, .outside, .pending, .absent, .absent, .absent] := by rfl

end LocalLaw.Supplement
