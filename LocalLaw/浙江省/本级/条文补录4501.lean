import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《浙江省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752afaea0604d7
原文节选
第九条（节选）　市、县社会保险行政部门根据国家规定的行业差别费率及行业内费率档次，确定行业基准费率，并报本级人民政府批准后实施。
报批后单项程序核对
-/
def check_01e6c2befb13_9 : Rule := ⟨"市、县社会保险行政部门根据国家规定的行业差别费率及行业内费率档次，确定行业基准费率，并", "报", "本级人民政府", .approval, .implement, none⟩
theorem rule_01e6c2befb13_9 (e : Evidence) : review check_01e6c2befb13_9 e = .met ↔ inOrder check_01e6c2befb13_9 e :=
  ordered_iff check_01e6c2befb13_9 e
example : tests check_01e6c2befb13_9 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176da9f91340519
原文节选
第六条（节选）　省经济和信息化主管部门会同省有关部门编制省数字经济发展规划，报省人民政府批准后组织实施。
报批后单项程序核对
-/
def check_8874c67ea657_6 : Rule := ⟨"省经济和信息化主管部门会同省有关部门编制省数字经济发展规划，", "报", "省人民政府", .approval, .organize, none⟩
theorem rule_8874c67ea657_6 (e : Evidence) : review check_8874c67ea657_6 e = .met ↔ inOrder check_8874c67ea657_6 e :=
  ordered_iff check_8874c67ea657_6 e
example : tests check_8874c67ea657_6 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省旅游条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e020498508ef
原文节选
第三十八条（节选）　对尚未纳入许可管理并具有一定风险性的旅游项目，省旅游安全专业委员会应当组织制定相关安全管理规范，明确安全监督管理职责分工和具体措施，由省安全生产委员会办事机构报省人民政府批准后实施；
报批后单项程序核对
-/
def check_41aaf2065c3f_38 : Rule := ⟨"对尚未纳入许可管理并具有一定风险性的旅游项目，省旅游安全专业委员会应当组织制定相关安全管理规范，明确安全监督管理职责分工和具体措施，由省安全生产委员会办事机构", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_41aaf2065c3f_38 (e : Evidence) : review check_41aaf2065c3f_38 e = .met ↔ inOrder check_41aaf2065c3f_38 e :=
  ordered_iff check_41aaf2065c3f_38 e
example : tests check_41aaf2065c3f_38 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省曹娥江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176894edf45186d
原文节选
第二十三条（节选）　曹娥江流域河道采砂规划由绍兴市人民政府水行政主管部门会同自然资源、交通运输、生态环境、住房城乡建设等部门和绍兴市曹娥江保护管理机构共同编制，经征求流域有关县级人民政府的意见，报绍兴市人民政府批准后实施，
报批后单项程序核对
-/
def check_cd402b52b1fa_23 : Rule := ⟨"曹娥江流域河道采砂规划由绍兴市人民政府水行政主管部门会同自然资源、交通运输、生态环境、住房城乡建设等部门和绍兴市曹娥江保护管理机构共同编制，经征求流域有关县级人民政府的意见，", "报", "绍兴市人民政府", .approval, .implement, none⟩
theorem rule_cd402b52b1fa_23 (e : Evidence) : review check_cd402b52b1fa_23 e = .met ↔ inOrder check_cd402b52b1fa_23 e :=
  ordered_iff check_cd402b52b1fa_23 e
example : tests check_cd402b52b1fa_23 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef330c2f09
原文节选
第二十七条（节选）　公墓、乡村公益性墓地的墓穴占地面积与使用年限、墓碑高度与面积，由省民政部门提出具体标准，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_a5d48e7916ba_27 : Rule := ⟨"公墓、乡村公益性墓地的墓穴占地面积与使用年限、墓碑高度与面积，由省民政部门提出具体标准，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_a5d48e7916ba_27 (e : Evidence) : review check_a5d48e7916ba_27 e = .met ↔ inOrder check_a5d48e7916ba_27 e :=
  ordered_iff check_a5d48e7916ba_27 e
example : tests check_a5d48e7916ba_27 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0652bd0c01bf6
原文节选
第八条（节选）　本省行政区域内跨县（市）江河湖泊的流域水生态环境保护规划，由省生态环境主管部门会同省发展改革、水行政等有关部门，根据国家流域水生态环境保护规划和本地实际情况编制，报省人民政府批准后实施，
报批后单项程序核对
-/
def check_f995474ca4e9_8 : Rule := ⟨"本省行政区域内跨县（市）江河湖泊的流域水生态环境保护规划，由省生态环境主管部门会同省发展改革、水行政等有关部门，根据国家流域水生态环境保护规划和本地实际情况编制，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_f995474ca4e9_8 (e : Evidence) : review check_f995474ca4e9_8 e = .met ↔ inOrder check_f995474ca4e9_8 e :=
  ordered_iff check_f995474ca4e9_8 e
example : tests check_f995474ca4e9_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省河湖保护治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bdaae3d5a75cc
原文节选
第五十一条（节选）　本条例规定的水行政主管部门的行政许可、行政处罚等具体管理权限，由省水行政主管部门规定，报省人民政府同意后实施。
报批后单项程序核对
-/
def check_0f4c5c2f849f_51 : Rule := ⟨"本条例规定的水行政主管部门的行政许可、行政处罚等具体管理权限，由省水行政主管部门规定，", "报", "省人民政府", .consent, .implement, none⟩
theorem rule_0f4c5c2f849f_51 (e : Evidence) : review check_0f4c5c2f849f_51 e = .met ↔ inOrder check_0f4c5c2f849f_51 e :=
  ordered_iff check_0f4c5c2f849f_51 e
example : tests check_0f4c5c2f849f_51 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d63673015c
原文节选
第七条（节选）　市、县燃气主管部门应当会同有关部门，根据当地国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，组织编制燃气发展规划，报本级人民政府批准后组织实施，
报批后单项程序核对
-/
def check_f8c3d578aea2_7 : Rule := ⟨"市、县燃气主管部门应当会同有关部门，根据当地国民经济和社会发展规划、国土空间规划、能源规划以及上一级燃气发展规划，组织编制燃气发展规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_f8c3d578aea2_7 (e : Evidence) : review check_f8c3d578aea2_7 e = .met ↔ inOrder check_f8c3d578aea2_7 e :=
  ordered_iff check_f8c3d578aea2_7 e
example : tests check_f8c3d578aea2_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285595b414fb
原文节选
第十一条（节选）　省地质矿产主管部门根据上一级矿产资源总体规划组织编制本省的矿产资源专项规划，经省人民政府同意后，报国务院地质矿产主管部门批准后实施。
报批后单项程序核对
-/
def check_92bb65534183_11 : Rule := ⟨"省地质矿产主管部门根据上一级矿产资源总体规划组织编制本省的矿产资源专项规划，经省人民政府同意后，", "报", "国务院地质矿产主管部门", .approval, .implement, none⟩
theorem rule_92bb65534183_11 (e : Evidence) : review check_92bb65534183_11 e = .met ↔ inOrder check_92bb65534183_11 e :=
  ordered_iff check_92bb65534183_11 e
example : tests check_92bb65534183_11 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
原文节选
第十条（节选）　最低生活保障标准的具体确定办法，由省人民政府民政部门会同有关部门制定，报省人民政府批准后实施。
报批后单项程序核对
-/
def check_f99aa438d81a_10 : Rule := ⟨"最低生活保障标准的具体确定办法，由省人民政府民政部门会同有关部门制定，", "报", "省人民政府", .approval, .implement, none⟩
theorem rule_f99aa438d81a_10 (e : Evidence) : review check_f99aa438d81a_10 e = .met ↔ inOrder check_f99aa438d81a_10 e :=
  ordered_iff check_f99aa438d81a_10 e
example : tests check_f99aa438d81a_10 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c06363b12aeb
原文节选
第二十二条（节选）　特殊情形下，由省粮食行政主管部门提出粮食企业实行最低、最高库存量的标准和具体实施时间，报省人民政府批准后向社会公布并实施。
报批后两项程序核对
-/
def check_eb63b04da706_22 : Rule := ⟨"特殊情形下，由省粮食行政主管部门提出粮食企业实行最低、最高库存量的标准和具体实施时间，", "报", "省人民政府", .approval, .publicNotice, some .implement⟩
theorem rule_eb63b04da706_22 (e : Evidence) : review check_eb63b04da706_22 e = .met ↔ inOrder check_eb63b04da706_22 e :=
  ordered_iff check_eb63b04da706_22 e
example : tests check_eb63b04da706_22 =
    [.met, .pending, .unmet, .pending, .unmet, .pending, .pending, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第三十六条（节选）　具体调整办法，由省劳动保障行政部门会同省财政部门制定，报省人民政府批准后执行。
报批后单项程序核对
-/
def check_e81b1a594a42_36 : Rule := ⟨"具体调整办法，由省劳动保障行政部门会同省财政部门制定，", "报", "省人民政府", .approval, .execute, none⟩
theorem rule_e81b1a594a42_36 (e : Evidence) : review check_e81b1a594a42_36 e = .met ↔ inOrder check_e81b1a594a42_36 e :=
  ordered_iff check_e81b1a594a42_36 e
example : tests check_e81b1a594a42_36 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《浙江省食品小作坊小餐饮店小食杂店和食品摊贩管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e84764f0690
原文节选
第七条（节选）　禁止目录由省食品安全监督管理部门制定，报省人民政府批准后施行；
报批后单项程序核对
-/
def check_e8f2963ffbec_7 : Rule := ⟨"禁止目录由省食品安全监督管理部门制定，", "报", "省人民政府", .approval, .commence, none⟩
theorem rule_e8f2963ffbec_7 (e : Evidence) : review check_e8f2963ffbec_7 e = .met ↔ inOrder check_e8f2963ffbec_7 e :=
  ordered_iff check_e8f2963ffbec_7 e
example : tests check_e8f2963ffbec_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
