import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第二十九条（节选）　青海湖景区内国家级自然保护区的保护和管理,依照《中华人民共和国自然保护区条例》的规定执行。
明列依据与办理记录核对
-/
def check_ca7e241896f9_29 : Rule :=
  ⟨"青海湖景区内国家级自然保护区的保护和管理,", .record, .rule, "依照《中华人民共和国自然保护区条例》的规定", "执行"⟩
theorem rule_ca7e241896f9_29 (e : Evidence) :
    review check_ca7e241896f9_29 e = .matched ↔ confirmed check_ca7e241896f9_29 e :=
  matched_iff check_ca7e241896f9_29 e
example : tests check_ca7e241896f9_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第十九条（节选）　州、县人民政府根据水土保持规划，划定青海湖流域水土流失重点预防区、监督区和治理区，
明列依据与办理记录核对
-/
def check_4ca40e61779d_19 : Rule :=
  ⟨"州、县人民政府", .record, .plan, "根据水土保持规划", "划定青海湖流域水土流失重点预防区、监督区和治理区"⟩
theorem rule_4ca40e61779d_19 (e : Evidence) :
    review check_4ca40e61779d_19 e = .matched ↔ confirmed check_4ca40e61779d_19 e :=
  matched_iff check_4ca40e61779d_19 e
example : tests check_4ca40e61779d_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十五条（节选）　列入常务委员会会议议程的地方性法规案的审议以及审查地方性法规和自治条例、单行条例的具体程序，按照《青海省人民代表大会及其常务委员会立法条例》的规定执行。
明列依据与办理记录核对
-/
def check_e2000a668a9f_25 : Rule :=
  ⟨"列入常务委员会会议议程的地方性法规案的审议以及审查地方性法规和自治条例、单行条例的具体程序，", .record, .rule, "按照《青海省人民代表大会及其常务委员会立法条例》的规定", "执行"⟩
theorem rule_e2000a668a9f_25 (e : Evidence) :
    review check_e2000a668a9f_25 e = .matched ↔ confirmed check_e2000a668a9f_25 e :=
  matched_iff check_e2000a668a9f_25 e
example : tests check_e2000a668a9f_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十六条（节选）　国民经济和社会发展规划纲要调整案、计划调整案、预算调整案、决算案的提出和审议，按照《青海省预算审查监督条例》《青海省人民代表大会常务委员会关于加强经济工作监督的决定》等规定执行。
明列依据与办理记录核对
-/
def check_e2000a668a9f_26 : Rule :=
  ⟨"国民经济和社会发展规划纲要调整案、计划调整案、预算调整案、决算案的提出和审议，", .record, .rule, "按照《青海省预算审查监督条例》《青海省人民代表大会常务委员会关于加强经济工作监督的决定》等规定", "执行"⟩
theorem rule_e2000a668a9f_26 (e : Evidence) :
    review check_e2000a668a9f_26 e = .matched ↔ confirmed check_e2000a668a9f_26 e :=
  matched_iff check_e2000a668a9f_26 e
example : tests check_e2000a668a9f_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第二十七条（节选）　人事任免案、撤职案的提出、审议和表决，按照《青海省人民代表大会常务委员会任免国家机关工作人员办法》的规定执行。
明列依据与办理记录核对
-/
def check_e2000a668a9f_27 : Rule :=
  ⟨"人事任免案、撤职案的提出、审议和表决，", .record, .rule, "按照《青海省人民代表大会常务委员会任免国家机关工作人员办法》的规定", "执行"⟩
theorem rule_e2000a668a9f_27 (e : Evidence) :
    review check_e2000a668a9f_27 e = .matched ↔ confirmed check_e2000a668a9f_27 e :=
  matched_iff check_e2000a668a9f_27 e
example : tests check_e2000a668a9f_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第三十一条（节选）　对在促进民族团结进步工作中作出突出贡献的集体和个人，按照法律法规和国家有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_6692b44af5fb_31 : Rule :=
  ⟨"对在促进民族团结进步工作中作出突出贡献的集体和个人，", .record, .rule, "按照法律法规和国家有关规定", "给予表彰和奖励"⟩
theorem rule_6692b44af5fb_31 (e : Evidence) :
    review check_6692b44af5fb_31 e = .matched ↔ confirmed check_6692b44af5fb_31 e :=
  matched_iff check_6692b44af5fb_31 e
example : tests check_6692b44af5fb_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第九条（节选）　对在全民健身工作中做出突出贡献的组织和个人，按照有关规定给予表彰、奖励。
明列依据与办理记录核对
-/
def check_525242599ec7_9 : Rule :=
  ⟨"对在全民健身工作中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰、奖励"⟩
theorem rule_525242599ec7_9 (e : Evidence) :
    review check_525242599ec7_9 e = .matched ↔ confirmed check_525242599ec7_9 e :=
  matched_iff check_525242599ec7_9 e
example : tests check_525242599ec7_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afe643f3dcb
原文节选
第二十七条（节选）　辅警因工受伤、致残、死亡的，按照规定享受相关待遇。
明列依据与办理记录核对
-/
def check_8259e09b21f0_27 : Rule :=
  ⟨"辅警因工受伤、致残、死亡的，", .record, .rule, "按照规定", "享受相关待遇"⟩
theorem rule_8259e09b21f0_27 (e : Evidence) :
    review check_8259e09b21f0_27 e = .matched ↔ confirmed check_8259e09b21f0_27 e :=
  matched_iff check_8259e09b21f0_27 e
example : tests check_8259e09b21f0_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省可可西里自然遗产地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e99850fbb48ab
原文节选
第二条（节选）　缓冲区是指按照法定程序划定并公布，
明列依据与办理记录核对
-/
def check_a5cdea476cfb_2 : Rule :=
  ⟨"缓冲区是指", .record, .process, "按照法定程序", "划定并公布"⟩
theorem rule_a5cdea476cfb_2 (e : Evidence) :
    review check_a5cdea476cfb_2 e = .matched ↔ confirmed check_a5cdea476cfb_2 e :=
  matched_iff check_a5cdea476cfb_2 e
example : tests check_a5cdea476cfb_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f39edabc3b13
原文节选
第四十五条（节选）　在选民直接选举人民代表大会的代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_3f133be2ef77_45 : Rule :=
  ⟨"在选民直接选举人民代表大会的代表时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_3f133be2ef77_45 (e : Evidence) :
    review check_3f133be2ef77_45 e = .matched ↔ confirmed check_3f133be2ef77_45 e :=
  matched_iff check_3f133be2ef77_45 e
example : tests check_3f133be2ef77_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128024f0f43ea
原文节选
第三十五条（节选）　农村牧区土地承包经营纠纷调解仲裁依照《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定执行。
明列依据与办理记录核对
-/
def check_3f743455ffc4_35 : Rule :=
  ⟨"农村牧区土地承包经营纠纷调解仲裁", .record, .rule, "依照《中华人民共和国农村土地承包经营纠纷调解仲裁法》的规定", "执行"⟩
theorem rule_3f743455ffc4_35 (e : Evidence) :
    review check_3f743455ffc4_35 e = .matched ↔ confirmed check_3f743455ffc4_35 e :=
  matched_iff check_3f743455ffc4_35 e
example : tests check_3f743455ffc4_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第七条（节选）　常务委员会听取和审议本级人民政府、人民法院和人民检察院的专项工作报告的议题，根据监督法第九条的规定确定。
明列依据与办理记录核对
-/
def check_29cdf146ee94_7 : Rule :=
  ⟨"常务委员会听取和审议本级人民政府、人民法院和人民检察院的专项工作报告的议题，", .record, .rule, "根据监督法第九条的规定", "确定"⟩
theorem rule_29cdf146ee94_7 (e : Evidence) :
    review check_29cdf146ee94_7 e = .matched ↔ confirmed check_29cdf146ee94_7 e :=
  matched_iff check_29cdf146ee94_7 e
example : tests check_29cdf146ee94_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801427942b7
原文节选
第二十五条（节选）　常务委员会可以根据需要，听取本级人民政府有关计划安排的重大建设项目执行情况的报告，
明列依据与可选行为核对
-/
def check_29cdf146ee94_25 : Rule :=
  ⟨"常务委员会", .option, .need, "根据需要", "听取本级人民政府有关计划安排的重大建设项目执行情况的报告"⟩
theorem rule_29cdf146ee94_25 (e : Evidence) :
    review check_29cdf146ee94_25 e = .matched ↔ confirmed check_29cdf146ee94_25 e :=
  matched_iff check_29cdf146ee94_25 e
example : tests check_29cdf146ee94_25 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd2da4a12fb3
原文节选
第二十九条（节选）　住房城乡建设、水利、交通运输等部门依照各自职责，对招标投标活动实施监督，
明列依据与办理记录核对
-/
def check_d9776e78a871_29 : Rule :=
  ⟨"住房城乡建设、水利、交通运输等部门", .record, .division, "依照各自职责", "对招标投标活动实施监督"⟩
theorem rule_d9776e78a871_29 (e : Evidence) :
    review check_d9776e78a871_29 e = .matched ↔ confirmed check_d9776e78a871_29 e :=
  matched_iff check_d9776e78a871_29 e
example : tests check_d9776e78a871_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第四十四条（节选）　村民委员会成员的选举、罢免、辞职、职务自行终止和补选，依照《中华人民共和国村民委员会组织法》和《青海省村民委员会选举办法》的规定执行。
明列依据与办理记录核对
-/
def check_655de84c6799_44 : Rule :=
  ⟨"村民委员会成员的选举、罢免、辞职、职务自行终止和补选，", .record, .rule, "依照《中华人民共和国村民委员会组织法》和《青海省村民委员会选举办法》的规定", "执行"⟩
theorem rule_655de84c6799_44 (e : Evidence) :
    review check_655de84c6799_44 e = .matched ↔ confirmed check_655de84c6799_44 e :=
  matched_iff check_655de84c6799_44 e
example : tests check_655de84c6799_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第十七条（节选）　国家建设征收养殖水面、河滩等，按照《青海省实施〈中华人民共和国土地管理法〉办法》的有关规定办理。
明列依据与办理记录核对
-/
def check_a0f29f0a6fec_17 : Rule :=
  ⟨"国家建设征收养殖水面、河滩等，", .record, .rule, "按照《青海省实施〈中华人民共和国土地管理法〉办法》的有关规定", "办理"⟩
theorem rule_a0f29f0a6fec_17 (e : Evidence) :
    review check_a0f29f0a6fec_17 e = .matched ↔ confirmed check_a0f29f0a6fec_17 e :=
  matched_iff check_a0f29f0a6fec_17 e
example : tests check_a0f29f0a6fec_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fad2a53bae
原文节选
第十九条（节选）　预备役部队的组建按国家有关规定执行。
明列依据与办理记录核对
-/
def check_36f94840e319_19 : Rule :=
  ⟨"预备役部队的组建", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_36f94840e319_19 (e : Evidence) :
    review check_36f94840e319_19 e = .matched ↔ confirmed check_36f94840e319_19 e :=
  matched_iff check_36f94840e319_19 e
example : tests check_36f94840e319_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b4cb6920eb5
原文节选
第三十一条（节选）　升放气球单位的资质要求和升放气球活动的条件，按照国务院气象主管机构的规定执行。
明列依据与办理记录核对
-/
def check_88d50fc3e043_31 : Rule :=
  ⟨"升放气球单位的资质要求和升放气球活动的条件，", .record, .rule, "按照国务院气象主管机构的规定", "执行"⟩
theorem rule_88d50fc3e043_31 (e : Evidence) :
    review check_88d50fc3e043_31 e = .matched ↔ confirmed check_88d50fc3e043_31 e :=
  matched_iff check_88d50fc3e043_31 e
example : tests check_88d50fc3e043_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第十四条（节选）　法律援助机构根据工作需要，综合考虑交通便利、公众需求等因素，
实际情况和需要核对
-/
def check_b5aace081283_14 : Rule :=
  ⟨"法律援助机构", .record, .need, "根据工作需要", "综合考虑交通便利、公众需求等因素"⟩
theorem rule_b5aace081283_14 (e : Evidence) :
    review check_b5aace081283_14 e = .matched ↔ confirmed check_b5aace081283_14 e :=
  matched_iff check_b5aace081283_14 e
example : tests check_b5aace081283_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省清洁能源产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963d5b9ddc3f8c
原文节选
第二十五条（节选）　省人民政府能源主管部门根据清洁能源合理利用率目标、电价承受能力、电力系统调节能力等实际，加快水电等调节电源建设，
实际情况和需要核对
-/
def check_949359fca10f_25 : Rule :=
  ⟨"省人民政府能源主管部门", .record, .circumstance, "根据清洁能源合理利用率目标、电价承受能力、电力系统调节能力等实际", "加快水电等调节电源建设"⟩
theorem rule_949359fca10f_25 (e : Evidence) :
    review check_949359fca10f_25 e = .matched ↔ confirmed check_949359fca10f_25 e :=
  matched_iff check_949359fca10f_25 e
example : tests check_949359fca10f_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第十条（节选）　湟水流域各类水环境功能区的水环境质量标准，按照省人民政府批准的《青海省水环境功能区划》的规定执行。
明列依据与办理记录核对
-/
def check_886bc59cec07_10 : Rule :=
  ⟨"湟水流域各类水环境功能区的水环境质量标准，", .record, .rule, "按照省人民政府批准的《青海省水环境功能区划》的规定", "执行"⟩
theorem rule_886bc59cec07_10 (e : Evidence) :
    review check_886bc59cec07_10 e = .matched ↔ confirmed check_886bc59cec07_10 e :=
  matched_iff check_886bc59cec07_10 e
example : tests check_886bc59cec07_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第七十五条（节选）　专项维修资金的交存、使用、管理按照国家和地方有关规定执行，
明列依据与办理记录核对
-/
def check_e5747f0801cf_75 : Rule :=
  ⟨"专项维修资金的交存、使用、管理", .record, .rule, "按照国家和地方有关规定", "执行"⟩
theorem rule_e5747f0801cf_75 (e : Evidence) :
    review check_e5747f0801cf_75 e = .matched ↔ confirmed check_e5747f0801cf_75 e :=
  matched_iff check_e5747f0801cf_75 e
example : tests check_e5747f0801cf_75 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第三十条（节选）　县级人民政府根据绿化工作需要，划定绿化封育区，
实际情况和需要核对
-/
def check_485e4db4bdc5_30 : Rule :=
  ⟨"县级人民政府", .record, .need, "根据绿化工作需要", "划定绿化封育区"⟩
theorem rule_485e4db4bdc5_30 (e : Evidence) :
    review check_485e4db4bdc5_30 e = .matched ↔ confirmed check_485e4db4bdc5_30 e :=
  matched_iff check_485e4db4bdc5_30 e
example : tests check_485e4db4bdc5_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省罚款和没收财物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1b48ae810e90
原文节选
第二十一条（节选）　监察、审计机关和财政、人事等主管部门根据各自的职责权限，互相配合，
明列依据与办理记录核对
-/
def check_0ae117306670_21 : Rule :=
  ⟨"监察、审计机关和财政、人事等主管部门", .record, .division, "根据各自的职责权限", "互相配合"⟩
theorem rule_0ae117306670_21 (e : Evidence) :
    review check_0ae117306670_21 e = .matched ↔ confirmed check_0ae117306670_21 e :=
  matched_iff check_0ae117306670_21 e
example : tests check_0ae117306670_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第六十三条（节选）　邮政企业按照国家规定办理特殊服务业务，
明列依据与办理记录核对
-/
def check_66dc5d6ff3a0_63 : Rule :=
  ⟨"邮政企业", .record, .rule, "按照国家规定", "办理特殊服务业务"⟩
theorem rule_66dc5d6ff3a0_63 (e : Evidence) :
    review check_66dc5d6ff3a0_63 e = .matched ↔ confirmed check_66dc5d6ff3a0_63 e :=
  matched_iff check_66dc5d6ff3a0_63 e
example : tests check_66dc5d6ff3a0_63 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第五十三条（节选）　高速公路的路政管理按照《青海省公路路政条例》的规定执行。
明列依据与办理记录核对
-/
def check_32250ed8d37c_53 : Rule :=
  ⟨"高速公路的路政管理", .record, .rule, "按照《青海省公路路政条例》的规定", "执行"⟩
theorem rule_32250ed8d37c_53 (e : Evidence) :
    review check_32250ed8d37c_53 e = .matched ↔ confirmed check_32250ed8d37c_53 e :=
  matched_iff check_32250ed8d37c_53 e
example : tests check_32250ed8d37c_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
