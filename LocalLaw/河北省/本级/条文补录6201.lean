import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《河北省人民代表大会常务委员会关于加强检察公益诉讼工作的决定》
https://flk.npc.gov.cn/detail?id=ff8080816ea248e7016ea6ea1b972095
原文节选
第十四条（节选）　审判机关对检察机关提出的财产保全、证据保全建议，应当及时审查，
履行时间限定核对
-/
def check_8d9f8ee866f8_14 : Rule :=
  ⟨"审判机关对检察机关提出的财产保全、证据保全建议，应当", "审查", .timely, none⟩
theorem rule_8d9f8ee866f8_14 (e : Evidence) :
    review check_8d9f8ee866f8_14 e = .met ↔ fulfilled check_8d9f8ee866f8_14 e :=
  met_iff check_8d9f8ee866f8_14 e
example : tests check_8d9f8ee866f8_14 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第四十二条（节选）　空缺职位应当及时补选。
履行时间限定核对
-/
def check_0137303619b7_42 : Rule :=
  ⟨"空缺职位应当", "补选", .timely, none⟩
theorem rule_0137303619b7_42 (e : Evidence) :
    review check_0137303619b7_42 e = .met ↔ fulfilled check_0137303619b7_42 e :=
  met_iff check_0137303619b7_42 e
example : tests check_0137303619b7_42 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省企业集体协商条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172c57610620833
原文节选
第二十六条（节选）　集体协商会议内容应当书面记录，
履行方式限定核对
-/
def check_2e375e61cdda_26 : Rule :=
  ⟨"集体协商会议内容应当", "记录", .written, none⟩
theorem rule_2e375e61cdda_26 (e : Evidence) :
    review check_2e375e61cdda_26 e = .met ↔ fulfilled check_2e375e61cdda_26 e :=
  met_iff check_2e375e61cdda_26 e
example : tests check_2e375e61cdda_26 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第十五条（节选）　接受折扣、佣金的经营者，也必须如实入账。
履行方式限定核对
-/
def check_6cd6b81ec9d7_15 : Rule :=
  ⟨"接受折扣、佣金的经营者，也必须", "入账", .truthful, none⟩
theorem rule_6cd6b81ec9d7_15 (e : Evidence) :
    review check_6cd6b81ec9d7_15 e = .met ↔ fulfilled check_6cd6b81ec9d7_15 e :=
  met_iff check_6cd6b81ec9d7_15 e
example : tests check_6cd6b81ec9d7_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第四十九条（节选）　本省与周边省、自治区、直辖市建立地下水管理协调合作机制，定期协商地下水管理重大事项，对在省、自治区、直辖市边界建设可能影响相邻地区地下水资源的重大项目，应当及时通报有关信息。
履行时间限定核对
-/
def check_128de23a49b2_49 : Rule :=
  ⟨"本省与周边省、自治区、直辖市建立地下水管理协调合作机制，定期协商地下水管理重大事项，对在省、自治区、直辖市边界建设可能影响相邻地区地下水资源的重大项目，应当", "通报有关信息", .timely, none⟩
theorem rule_128de23a49b2_49 (e : Evidence) :
    review check_128de23a49b2_49 e = .met ↔ fulfilled check_128de23a49b2_49 e :=
  met_iff check_128de23a49b2_49 e
example : tests check_128de23a49b2_49 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第二十五条（节选）　机关、企业事业单位、社会团体等应当优先采购可循环利用、有利于保护环境的产品、设备和设施，
履行方式限定核对
-/
def check_8b9a2175b1ed_25 : Rule :=
  ⟨"机关、企业事业单位、社会团体等应当", "采购可循环利用、有利于保护环境的产品、设备和设施", .priority, none⟩
theorem rule_8b9a2175b1ed_25 (e : Evidence) :
    review check_8b9a2175b1ed_25 e = .met ↔ fulfilled check_8b9a2175b1ed_25 e :=
  met_iff check_8b9a2175b1ed_25 e
example : tests check_8b9a2175b1ed_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第十五条（节选）　栽培、整修或者其他作业遗留的渣土、枝叶等杂物，管理单位或者个人应当及时清除。
履行时间限定核对
-/
def check_204ded70c591_15 : Rule :=
  ⟨"栽培、整修或者其他作业遗留的渣土、枝叶等杂物，管理单位或者个人应当", "清除", .timely, none⟩
theorem rule_204ded70c591_15 (e : Evidence) :
    review check_204ded70c591_15 e = .met ↔ fulfilled check_204ded70c591_15 e :=
  met_iff check_204ded70c591_15 e
example : tests check_204ded70c591_15 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第四十四条（节选）　机动车和非道路移动机械所有者或者使用者，被告知排放大气污染物超过标准的，应当及时进行维修，
履行时间限定核对
-/
def check_72943cdb3206_44 : Rule :=
  ⟨"机动车和非道路移动机械所有者或者使用者，被告知排放大气污染物超过标准的，应当", "进行维修", .timely, none⟩
theorem rule_72943cdb3206_44 (e : Evidence) :
    review check_72943cdb3206_44 e = .met ↔ fulfilled check_72943cdb3206_44 e :=
  met_iff check_72943cdb3206_44 e
example : tests check_72943cdb3206_44 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第五十一条（节选）　园林绿化应当优先种植耐旱型花草树木，
履行方式限定核对
-/
def check_68cbbe0d7045_51 : Rule :=
  ⟨"园林绿化应当", "种植耐旱型花草树木", .priority, none⟩
theorem rule_68cbbe0d7045_51 (e : Evidence) :
    review check_68cbbe0d7045_51 e = .met ↔ fulfilled check_68cbbe0d7045_51 e :=
  met_iff check_68cbbe0d7045_51 e
example : tests check_68cbbe0d7045_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第十二条（节选）　捐赠人有权查询、复制其捐赠财产管理使用的有关资料，红十字会应当及时主动向捐赠人反馈有关情况。
履行时间限定核对
-/
def check_a338067dce67_12 : Rule :=
  ⟨"捐赠人有权查询、复制其捐赠财产管理使用的有关资料，红十字会应当", "主动向捐赠人反馈有关情况", .timely, none⟩
theorem rule_a338067dce67_12 (e : Evidence) :
    review check_a338067dce67_12 e = .met ↔ fulfilled check_a338067dce67_12 e :=
  met_iff check_a338067dce67_12 e
example : tests check_a338067dce67_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第七条（节选）　村民普遍关心的涉及村民切身利益的事项应当及时公开。
履行时间限定核对
-/
def check_d9248bd9d7f8_7 : Rule :=
  ⟨"村民普遍关心的涉及村民切身利益的事项应当", "公开", .timely, none⟩
theorem rule_d9248bd9d7f8_7 (e : Evidence) :
    review check_d9248bd9d7f8_7 e = .met ↔ fulfilled check_d9248bd9d7f8_7 e :=
  met_iff check_d9248bd9d7f8_7 e
example : tests check_d9248bd9d7f8_7 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第五十一条（节选）　电力设施所有权人或者经营管理人应当定期对电力设施进行巡检、维护，
履行时间限定核对
-/
def check_7cba8fe9d43a_51 : Rule :=
  ⟨"电力设施所有权人或者经营管理人应当", "对电力设施进行巡检、维护", .periodic, none⟩
theorem rule_7cba8fe9d43a_51 (e : Evidence) :
    review check_7cba8fe9d43a_51 e = .met ↔ fulfilled check_7cba8fe9d43a_51 e :=
  met_iff check_7cba8fe9d43a_51 e
example : tests check_7cba8fe9d43a_51 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .met, .pending, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第五十七条（节选）　电力设施弃用或者报废的，电力设施所有权人或者经营管理人应当及时拆除；
履行时间限定核对
-/
def check_7cba8fe9d43a_57 : Rule :=
  ⟨"电力设施弃用或者报废的，电力设施所有权人或者经营管理人应当", "拆除", .timely, none⟩
theorem rule_7cba8fe9d43a_57 (e : Evidence) :
    review check_7cba8fe9d43a_57 e = .met ↔ fulfilled check_7cba8fe9d43a_57 e :=
  met_iff check_7cba8fe9d43a_57 e
example : tests check_7cba8fe9d43a_57 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第三十二条（节选）　县级以上人民政府及其知识产权主管部门、管理部门和相关部门在科技计划、成果转化、创新基金等立项中，应当优先支持具有自主知识产权的项目或者产品。
履行方式限定核对
-/
def check_e6bc2931737d_32 : Rule :=
  ⟨"县级以上人民政府及其知识产权主管部门、管理部门和相关部门在科技计划、成果转化、创新基金等立项中，应当", "支持具有自主知识产权的项目或者产品", .priority, none⟩
theorem rule_e6bc2931737d_32 (e : Evidence) :
    review check_e6bc2931737d_32 e = .met ↔ fulfilled check_e6bc2931737d_32 e :=
  met_iff check_e6bc2931737d_32 e
example : tests check_e6bc2931737d_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省社会信用信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f971187f7e
原文节选
第二十条（节选）　依法公开信息是依照法律、法规和规章规定应当主动公开的信息，
履行方式限定核对
-/
def check_c80fa973b298_20 : Rule :=
  ⟨"依法公开信息是依照法律、法规和规章规定应当", "公开的信息", .proactive, none⟩
theorem rule_c80fa973b298_20 (e : Evidence) :
    review check_c80fa973b298_20 e = .met ↔ fulfilled check_c80fa973b298_20 e :=
  met_iff check_c80fa973b298_20 e
example : tests check_c80fa973b298_20 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二十五条（节选）　转业军官、安排工作的军士和义务兵到接收安置单位报到后，接收安置单位应当及时为其办理定编定岗、定职定级，
履行时间限定核对
-/
def check_9542cafb405c_25 : Rule :=
  ⟨"转业军官、安排工作的军士和义务兵到接收安置单位报到后，接收安置单位应当", "为其办理定编定岗、定职定级", .timely, none⟩
theorem rule_9542cafb405c_25 (e : Evidence) :
    review check_9542cafb405c_25 e = .met ↔ fulfilled check_9542cafb405c_25 e :=
  met_iff check_9542cafb405c_25 e
example : tests check_9542cafb405c_25 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
