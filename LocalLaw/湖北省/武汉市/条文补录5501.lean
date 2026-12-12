import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《武汉市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb526019e1b1c96771c9a
原文节选
第二十二条（节选）　因公共利益的需要，城市更新确需征收国有土地上房屋或者集体土地的，由区人民政府依法进行征收。
依法办理主体核对
-/
def check_88e8154fb0b1_22 : Rule := ⟨"因公共利益的需要，城市更新确需征收国有土地上房屋或者集体土地的，", "区人民政府", .assigned, "进行征收"⟩
theorem rule_88e8154fb0b1_22 (e : Evidence) :
    review check_88e8154fb0b1_22 e = .confirmed ↔ verified check_88e8154fb0b1_22 e :=
  verified_iff check_88e8154fb0b1_22 e
example : tests check_88e8154fb0b1_22 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第二十八条（节选）　对与履行行政管理职责有关的特定民事纠纷，行政机关或者法律、法规、规章授权的组织可以依法根据当事人的申请作出裁决，并告知当事人救济途径。
依法许可事项核对
-/
def check_a15f76180be2_28 : Rule := ⟨"对与履行行政管理职责有关的特定民事纠纷，", "行政机关或者法律、法规、规章授权的组织", .permission, "根据当事人的申请作出裁决，并告知当事人救济途径"⟩
theorem rule_a15f76180be2_28 (e : Evidence) :
    review check_a15f76180be2_28 e = .confirmed ↔ verified check_a15f76180be2_28 e :=
  verified_iff check_a15f76180be2_28 e
example : tests check_a15f76180be2_28 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第七十一条（节选）　违反本办法规定，擅自改变停车场使用性质和用途的，由城市管理、规划部门依法处理。
依法办理主体核对
-/
def check_d0d85bf6baa2_71 : Rule := ⟨"违反本办法规定，擅自改变停车场使用性质和用途的，", "城市管理、规划部门", .assigned, "处理"⟩
theorem rule_d0d85bf6baa2_71 (e : Evidence) :
    review check_d0d85bf6baa2_71 e = .confirmed ↔ verified check_d0d85bf6baa2_71 e :=
  verified_iff check_d0d85bf6baa2_71 e
example : tests check_d0d85bf6baa2_71 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第十四条（节选）　城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任人的确定、责任区的责任要求存在争议的，由市城市管理主管部门依法予以确定。
依法办理主体核对
-/
def check_9ac0f760eb03_14 : Rule := ⟨"城乡结合部或者行政辖区的接壤地区责任不清的，以及对责任人的确定、责任区的责任要求存在争议的，", "市城市管理主管部门", .assigned, "予以确定"⟩
theorem rule_9ac0f760eb03_14 (e : Evidence) :
    review check_9ac0f760eb03_14 e = .confirmed ↔ verified check_9ac0f760eb03_14 e :=
  verified_iff check_9ac0f760eb03_14 e
example : tests check_9ac0f760eb03_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第四十三条（节选）　托育服务组织及其从业人员体罚或者变相体罚婴幼儿，歧视、侮辱、虐待婴幼儿，实施其他违反职业道德规范或者损害婴幼儿身心健康的行为，由相关部门依法处理。
依法办理主体核对
-/
def check_a361da0f0272_43 : Rule := ⟨"托育服务组织及其从业人员体罚或者变相体罚婴幼儿，歧视、侮辱、虐待婴幼儿，实施其他违反职业道德规范或者损害婴幼儿身心健康的行为，", "相关部门", .assigned, "处理"⟩
theorem rule_a361da0f0272_43 (e : Evidence) :
    review check_a361da0f0272_43 e = .confirmed ↔ verified check_a361da0f0272_43 e :=
  verified_iff check_a361da0f0272_43 e
example : tests check_a361da0f0272_43 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第三十条（节选）　对违反林业、园林、环保等有关规定的，由林业、园林、环保部门依法予以处罚。
依法办理主体核对
-/
def check_e86d94a9dbed_30 : Rule := ⟨"对违反林业、园林、环保等有关规定的，", "林业、园林、环保部门", .assigned, "予以处罚"⟩
theorem rule_e86d94a9dbed_30 (e : Evidence) :
    review check_e86d94a9dbed_30 e = .confirmed ↔ verified check_e86d94a9dbed_30 e :=
  verified_iff check_e86d94a9dbed_30 e
example : tests check_e86d94a9dbed_30 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第二十七条（节选）　对污染湖泊、破坏生态等损害社会公共利益的行为，人民检察院或者符合《中华人民共和国生态环境法典》规定的社会组织可以依法向人民法院提起诉讼。
依法许可事项核对
-/
def check_5f86a9b1f830_27 : Rule := ⟨"对污染湖泊、破坏生态等损害社会公共利益的行为，", "人民检察院或者符合《中华人民共和国生态环境法典》规定的社会组织", .permission, "向人民法院提起诉讼"⟩
theorem rule_5f86a9b1f830_27 (e : Evidence) :
    review check_5f86a9b1f830_27 e = .confirmed ↔ verified check_5f86a9b1f830_27 e :=
  verified_iff check_5f86a9b1f830_27 e
example : tests check_5f86a9b1f830_27 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第三十三条（节选）　在湖泊外围控制范围和绿化用地范围内违法建设建筑物、构筑物的，由城市管理执法部门依法予以处罚。
依法办理主体核对
-/
def check_5f86a9b1f830_33 : Rule := ⟨"在湖泊外围控制范围和绿化用地范围内违法建设建筑物、构筑物的，", "城市管理执法部门", .assigned, "予以处罚"⟩
theorem rule_5f86a9b1f830_33 (e : Evidence) :
    review check_5f86a9b1f830_33 e = .confirmed ↔ verified check_5f86a9b1f830_33 e :=
  verified_iff check_5f86a9b1f830_33 e
example : tests check_5f86a9b1f830_33 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《武汉市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff174d5082
原文节选
第二十八条（节选）　见义勇为人员因见义勇为遭受人身伤亡或者财产损失的，受益人应当依法给予适当补偿。
依法履行事项核对
-/
def check_1de8a7f27c28_28 : Rule := ⟨"见义勇为人员因见义勇为遭受人身伤亡或者财产损失的，", "受益人", .duty, "给予适当补偿"⟩
theorem rule_1de8a7f27c28_28 (e : Evidence) :
    review check_1de8a7f27c28_28 e = .confirmed ↔ verified check_1de8a7f27c28_28 e :=
  verified_iff check_1de8a7f27c28_28 e
example : tests check_1de8a7f27c28_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
