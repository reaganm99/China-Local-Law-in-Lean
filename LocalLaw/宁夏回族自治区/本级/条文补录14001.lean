import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第二十一条（节选）　复检结果为终局结论，所需费用由责任方承担。
明列经办方与办理记录
-/
def check_1b117e7da3da_21 : Rule :=
  ⟨"复检结果为终局结论，所需费用", "责任方", .listed, "承担"⟩
theorem rule_1b117e7da3da_21 (e : Evidence) :
    recorded check_1b117e7da3da_21 e = true ↔ e.inScope check_1b117e7da3da_21.context = true ∧
      e.sameMatter = true ∧ required check_1b117e7da3da_21 e :=
  recorded_iff check_1b117e7da3da_21 e
example : tests check_1b117e7da3da_21 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会人事任免工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723b4e29485afd
原文节选
第三十条（节选）　向常务委员会提出辞职，辞职人必须写出书面辞职请求，由主任会议印发常务委员会会议审议。
明列经办方与办理记录
-/
def check_68a99bfa92ab_30 : Rule :=
  ⟨"向常务委员会提出辞职，辞职人必须写出书面辞职请求，", "主任会议", .listed, "印发常务委员会会议审议"⟩
theorem rule_68a99bfa92ab_30 (e : Evidence) :
    recorded check_68a99bfa92ab_30 e = true ↔ e.inScope check_68a99bfa92ab_30.context = true ∧
      e.sameMatter = true ∧ required check_68a99bfa92ab_30 e :=
  recorded_iff check_68a99bfa92ab_30 e
example : tests check_68a99bfa92ab_30 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181822581440182a08f706d354a
原文节选
第十九条（节选）　主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，由常务委员会会议审议。
明列经办方与办理记录
-/
def check_aff1184042ef_19 : Rule :=
  ⟨"主任会议可以向常务委员会提出属于常务委员会职权范围内的议案，", "常务委员会会议", .listed, "审议"⟩
theorem rule_aff1184042ef_19 (e : Evidence) :
    recorded check_aff1184042ef_19 e = true ↔ e.inScope check_aff1184042ef_19.context = true ∧
      e.sameMatter = true ∧ required check_aff1184042ef_19 e :=
  recorded_iff check_aff1184042ef_19 e
example : tests check_aff1184042ef_19 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第三十七条（节选）　职务科技成果转化后，由科技成果完成单位对完成、转化科技成果做出重要贡献的人员给予奖励和报酬。
明列经办方与办理记录
-/
def check_5b27dbb86639_37 : Rule :=
  ⟨"职务科技成果转化后，", "科技成果完成单位对完成、转化科技成果做出重要贡献的人员", .listed, "给予奖励和报酬"⟩
theorem rule_5b27dbb86639_37 (e : Evidence) :
    recorded check_5b27dbb86639_37 e = true ↔ e.inScope check_5b27dbb86639_37.context = true ∧
      e.sameMatter = true ∧ required check_5b27dbb86639_37 e :=
  recorded_iff check_5b27dbb86639_37 e
example : tests check_5b27dbb86639_37 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a036bfdf061a7c
原文节选
第十六条（节选）　责任主体灭失的固体废物，由县级以上人民政府负责组织处理。
明列经办方与办理记录
-/
def check_81eb94a0b204_16 : Rule :=
  ⟨"责任主体灭失的固体废物，", "县级以上人民政府", .listed, "负责组织处理"⟩
theorem rule_81eb94a0b204_16 (e : Evidence) :
    recorded check_81eb94a0b204_16 e = true ↔ e.inScope check_81eb94a0b204_16.context = true ∧
      e.sameMatter = true ∧ required check_81eb94a0b204_16 e :=
  recorded_iff check_81eb94a0b204_16 e
example : tests check_81eb94a0b204_16 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第四十七条（节选）　对符合国土空间详细规划和规划条件的，由设区的市、县（市）人民政府自然资源主管部门核发建设工程规划许可证。
明列经办方与办理记录
-/
def check_2621b1950e60_47 : Rule :=
  ⟨"对符合国土空间详细规划和规划条件的，", "设区的市、县（市）人民政府自然资源主管部门", .listed, "核发建设工程规划许可证"⟩
theorem rule_2621b1950e60_47 (e : Evidence) :
    recorded check_2621b1950e60_47 e = true ↔ e.inScope check_2621b1950e60_47.context = true ∧
      e.sameMatter = true ∧ required check_2621b1950e60_47 e :=
  recorded_iff check_2621b1950e60_47 e
example : tests check_2621b1950e60_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01963356d100760a
原文节选
第二十六条（节选）　承担修剪费用的办法，由城市人民政府规定。
明列经办方与办理记录
-/
def check_b31bf001f97b_26 : Rule :=
  ⟨"承担修剪费用的办法，", "城市人民政府", .listed, "规定"⟩
theorem rule_b31bf001f97b_26 (e : Evidence) :
    recorded check_b31bf001f97b_26 e = true ↔ e.inScope check_b31bf001f97b_26.context = true ∧
      e.sameMatter = true ∧ required check_b31bf001f97b_26 e :=
  recorded_iff check_b31bf001f97b_26 e
example : tests check_b31bf001f97b_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第三十条（节选）　市、县（区）人民政府农业行政主管部门和土地行政主管部门应当根据国家规定的耕地等级评定标准和当地实际情况，制订基本农田地力分等定级方案，经本级人民政府审核，上一级农业行政主管部门和土地行政主管部门批准，由本级农业行政主管部门会同土地行政主管部门组织实施。
牵头方与会同方的同案记录
-/
def check_8cc958491582_30 : Rule :=
  ⟨"市、县（区）人民政府农业行政主管部门和土地行政主管部门应当根据国家规定的耕地等级评定标准和当地实际情况，制订基本农田地力分等定级方案，经本级人民政府审核，上一级农业行政主管部门和土地行政主管部门批准，", "本级农业行政主管部门", .joined "土地行政主管部门", "组织实施"⟩
theorem rule_8cc958491582_30 (e : Evidence) :
    recorded check_8cc958491582_30 e = true ↔ e.inScope check_8cc958491582_30.context = true ∧
      e.sameMatter = true ∧ required check_8cc958491582_30 e :=
  recorded_iff check_8cc958491582_30 e
example : tests check_8cc958491582_30 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第七十四条（节选）　违反本条例规定，除宗教团体外，行业协会、商会、企业、个体工商户名称中含有宗教内容的，由宗教事务部门会同有关部门责令改正，给予批评教育。
牵头方与会同方的同案记录
-/
def check_cb084507879e_74 : Rule :=
  ⟨"违反本条例规定，除宗教团体外，行业协会、商会、企业、个体工商户名称中含有宗教内容的，", "宗教事务部门", .joined "有关部门", "责令改正，给予批评教育"⟩
theorem rule_cb084507879e_74 (e : Evidence) :
    recorded check_cb084507879e_74 e = true ↔ e.inScope check_cb084507879e_74.context = true ∧
      e.sameMatter = true ∧ required check_cb084507879e_74 e :=
  recorded_iff check_cb084507879e_74 e
example : tests check_cb084507879e_74 =
    [true, false, false, false, false, false, false, false, false, true, false, false] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a2a1327457f59
原文节选
第四十六条（节选）　五分之一以上常务委员会组成人员书面联名，可以提议组织关于特定问题的调查委员会，由主任会议决定提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，再决定提请常务委员会会议审议。
明列经办方与办理记录
-/
def check_b4591d5a5cb1_46 : Rule :=
  ⟨"五分之一以上常务委员会组成人员书面联名，可以提议组织关于特定问题的调查委员会，", "主任会议", .listed, "决定提请常务委员会会议审议，或者先交有关专门委员会审议、提出报告，再决定提请常务委员会会议审议"⟩
theorem rule_b4591d5a5cb1_46 (e : Evidence) :
    recorded check_b4591d5a5cb1_46 e = true ↔ e.inScope check_b4591d5a5cb1_46.context = true ∧
      e.sameMatter = true ∧ required check_b4591d5a5cb1_46 e :=
  recorded_iff check_b4591d5a5cb1_46 e
example : tests check_b4591d5a5cb1_46 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15d94b3670c39
原文节选
第五条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处或者乡镇人民政府提出，报所在地的县（市、区）人民政府批准。
备选经办方的同案记录
-/
def check_db5c74670888_5 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整，", "街道办事处", .either "乡镇人民政府", "提出，报所在地的县（市、区）人民政府批准"⟩
theorem rule_db5c74670888_5 (e : Evidence) :
    recorded check_db5c74670888_5 e = true ↔ e.inScope check_db5c74670888_5.context = true ∧
      e.sameMatter = true ∧ required check_db5c74670888_5 e :=
  recorded_iff check_db5c74670888_5 e
example : tests check_db5c74670888_5 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b38af50017b39c0c17e036d
原文节选
第八条（节选）　对在文物保护工作中取得显著成绩的单位和个人，由县级以上人民政府给予表彰、奖励。
明列经办方与办理记录
-/
def check_c16c85cf3155_8 : Rule :=
  ⟨"对在文物保护工作中取得显著成绩的单位和个人，", "县级以上人民政府", .listed, "给予表彰、奖励"⟩
theorem rule_c16c85cf3155_8 (e : Evidence) :
    recorded check_c16c85cf3155_8 e = true ↔ e.inScope check_c16c85cf3155_8.context = true ∧
      e.sameMatter = true ∧ required check_c16c85cf3155_8 e :=
  recorded_iff check_c16c85cf3155_8 e
example : tests check_c16c85cf3155_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第八条（节选）　在开发、利用、节约、保护、管理水资源和防治水害等工作方面成绩显著的单位和个人，由县级以上人民政府给予表彰奖励。
明列经办方与办理记录
-/
def check_0422c44dafe8_8 : Rule :=
  ⟨"在开发、利用、节约、保护、管理水资源和防治水害等工作方面成绩显著的单位和个人，", "县级以上人民政府", .listed, "给予表彰奖励"⟩
theorem rule_0422c44dafe8_8 (e : Evidence) :
    recorded check_0422c44dafe8_8 e = true ↔ e.inScope check_0422c44dafe8_8.context = true ∧
      e.sameMatter = true ∧ required check_0422c44dafe8_8 e :=
  recorded_iff check_0422c44dafe8_8 e
example : tests check_0422c44dafe8_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101940718b775253a
原文节选
第三十三条（节选）　自治区行政区域内饮用水水源保护区的划定，由有关设区的市、县级人民政府提出划定方案，报自治区人民政府批准。
明列经办方与办理记录
-/
def check_0422c44dafe8_33 : Rule :=
  ⟨"自治区行政区域内饮用水水源保护区的划定，", "有关设区的市、县级人民政府", .listed, "提出划定方案，报自治区人民政府批准"⟩
theorem rule_0422c44dafe8_33 (e : Evidence) :
    recorded check_0422c44dafe8_33 e = true ↔ e.inScope check_0422c44dafe8_33.context = true ∧
      e.sameMatter = true ∧ required check_0422c44dafe8_33 e :=
  recorded_iff check_0422c44dafe8_33 e
example : tests check_0422c44dafe8_33 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744e395bbe0e3b
原文节选
第四十八条（节选）　违反本办法规定，生产用能较高产品的单位超过单位产品能耗限额标准用能，情节严重的，逾期不治理或者没有达到治理要求的，由县级以上人民政府节能行政主管部门报请本级人民政府按照规定的权限责令停业整顿或者关闭。
明列经办方与办理记录
-/
def check_cc38368cd389_48 : Rule :=
  ⟨"违反本办法规定，生产用能较高产品的单位超过单位产品能耗限额标准用能，情节严重的，逾期不治理或者没有达到治理要求的，", "县级以上人民政府节能行政主管部门", .listed, "报请本级人民政府按照规定的权限责令停业整顿或者关闭"⟩
theorem rule_cc38368cd389_48 (e : Evidence) :
    recorded check_cc38368cd389_48 e = true ↔ e.inScope check_cc38368cd389_48.context = true ∧
      e.sameMatter = true ∧ required check_cc38368cd389_48 e :=
  recorded_iff check_cc38368cd389_48 e
example : tests check_cc38368cd389_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区岩画保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e7b0744d0
原文节选
第八条（节选）　对在岩画保护、研究工作中做出突出贡献的单位和个人，由县级以上人民政府或者文物主管部门给予表彰奖励。
备选经办方的同案记录
-/
def check_67b64eb1b442_8 : Rule :=
  ⟨"对在岩画保护、研究工作中做出突出贡献的单位和个人，", "县级以上人民政府", .either "文物主管部门", "给予表彰奖励"⟩
theorem rule_67b64eb1b442_8 (e : Evidence) :
    recorded check_67b64eb1b442_8 e = true ↔ e.inScope check_67b64eb1b442_8.context = true ∧
      e.sameMatter = true ∧ required check_67b64eb1b442_8 e :=
  recorded_iff check_67b64eb1b442_8 e
example : tests check_67b64eb1b442_8 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第八条（节选）　县级以上人民政府应当坚持开发区以发展实体经济为主的功能定位，理顺开发区与行政区的关系，逐步剥离开发区教育、卫生、民政救助等社会事务管理职能，由属地人民政府承担。
明列经办方与办理记录
-/
def check_85dc92405fb4_8 : Rule :=
  ⟨"县级以上人民政府应当坚持开发区以发展实体经济为主的功能定位，理顺开发区与行政区的关系，逐步剥离开发区教育、卫生、民政救助等社会事务管理职能，", "属地人民政府", .listed, "承担"⟩
theorem rule_85dc92405fb4_8 (e : Evidence) :
    recorded check_85dc92405fb4_8 e = true ↔ e.inScope check_85dc92405fb4_8.context = true ∧
      e.sameMatter = true ∧ required check_85dc92405fb4_8 e :=
  recorded_iff check_85dc92405fb4_8 e
example : tests check_85dc92405fb4_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区散装水泥促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea14ec2983
原文节选
第十二条（节选）　禁止现场搅拌混凝土和砂浆的具体范围和起始时间，由设区的市、县(市、区)人民政府规定，并向社会公告。
明列经办方与办理记录
-/
def check_d29709da019b_12 : Rule :=
  ⟨"禁止现场搅拌混凝土和砂浆的具体范围和起始时间，", "设区的市、县(市、区)人民政府", .listed, "规定，并向社会公告"⟩
theorem rule_d29709da019b_12 (e : Evidence) :
    recorded check_d29709da019b_12 e = true ↔ e.inScope check_d29709da019b_12.context = true ∧
      e.sameMatter = true ∧ required check_d29709da019b_12 e :=
  recorded_iff check_d29709da019b_12 e
example : tests check_d29709da019b_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第四十七条（节选）　对利用投诉举报牟取不正当利益等侵害民营经济组织合法权益的行为，由县级以上人民政府市场监督管理等部门依法处理。
明列经办方与办理记录
-/
def check_dd13725a4479_47 : Rule :=
  ⟨"对利用投诉举报牟取不正当利益等侵害民营经济组织合法权益的行为，", "县级以上人民政府市场监督管理等部门", .listed, "依法处理"⟩
theorem rule_dd13725a4479_47 (e : Evidence) :
    recorded check_dd13725a4479_47 e = true ↔ e.inScope check_dd13725a4479_47.context = true ∧
      e.sameMatter = true ∧ required check_dd13725a4479_47 e :=
  recorded_iff check_dd13725a4479_47 e
example : tests check_dd13725a4479_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ffca357231a6
原文节选
第五条（节选）　对在气象工作中做出突出贡献的单位和个人，由县级以上人民政府或者气象主管机构予以表彰和奖励。
备选经办方的同案记录
-/
def check_4f0ce48c8e81_5 : Rule :=
  ⟨"对在气象工作中做出突出贡献的单位和个人，", "县级以上人民政府", .either "气象主管机构", "予以表彰和奖励"⟩
theorem rule_4f0ce48c8e81_5 (e : Evidence) :
    recorded check_4f0ce48c8e81_5 e = true ↔ e.inScope check_4f0ce48c8e81_5.context = true ∧
      e.sameMatter = true ∧ required check_4f0ce48c8e81_5 e :=
  recorded_iff check_4f0ce48c8e81_5 e
example : tests check_4f0ce48c8e81_5 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第二十八条（节选）　饮用水水源保护区的划定，由有关市、县人民政府提出方案，报自治区人民政府批准。
明列经办方与办理记录
-/
def check_6c459d7cdb52_28 : Rule :=
  ⟨"饮用水水源保护区的划定，", "有关市、县人民政府", .listed, "提出方案，报自治区人民政府批准"⟩
theorem rule_6c459d7cdb52_28 (e : Evidence) :
    recorded check_6c459d7cdb52_28 e = true ↔ e.inScope check_6c459d7cdb52_28.context = true ∧
      e.sameMatter = true ∧ required check_6c459d7cdb52_28 e :=
  recorded_iff check_6c459d7cdb52_28 e
example : tests check_6c459d7cdb52_28 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区河湖管理保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c745b52b63cd8
原文节选
第十条（节选）　河湖管理保护名录由自治区人民政府水行政主管部门编制，报自治区人民政府批准后公布实施。
明列经办方与办理记录
-/
def check_2bc87f90eaa3_10 : Rule :=
  ⟨"河湖管理保护名录", "自治区人民政府水行政主管部门", .listed, "编制，报自治区人民政府批准后公布实施"⟩
theorem rule_2bc87f90eaa3_10 (e : Evidence) :
    recorded check_2bc87f90eaa3_10 e = true ↔ e.inScope check_2bc87f90eaa3_10.context = true ∧
      e.sameMatter = true ∧ required check_2bc87f90eaa3_10 e :=
  recorded_iff check_2bc87f90eaa3_10 e
example : tests check_2bc87f90eaa3_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b41ed0fbd7dea
原文节选
第三十二条（节选）　管道燃气用户需要扩大用气范围、改变燃气用途或者改装、拆除固定燃气设施的，应当经管道燃气经营企业同意后，由专业技术人员进行操作。
明列经办方与办理记录
-/
def check_31dd8a21a374_32 : Rule :=
  ⟨"管道燃气用户需要扩大用气范围、改变燃气用途或者改装、拆除固定燃气设施的，应当经管道燃气经营企业同意后，", "专业技术人员", .listed, "进行操作"⟩
theorem rule_31dd8a21a374_32 (e : Evidence) :
    recorded check_31dd8a21a374_32 e = true ↔ e.inScope check_31dd8a21a374_32.context = true ∧
      e.sameMatter = true ∧ required check_31dd8a21a374_32 e :=
  recorded_iff check_31dd8a21a374_32 e
example : tests check_31dd8a21a374_32 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d4b83dc360c
原文节选
第十五条（节选）　见义勇为人员及其事迹、贡献的具体认定标准，由自治区见义勇为工作机构制定。
明列经办方与办理记录
-/
def check_d13b2347e786_15 : Rule :=
  ⟨"见义勇为人员及其事迹、贡献的具体认定标准，", "自治区见义勇为工作机构", .listed, "制定"⟩
theorem rule_d13b2347e786_15 (e : Evidence) :
    recorded check_d13b2347e786_15 e = true ↔ e.inScope check_d13b2347e786_15.context = true ∧
      e.sameMatter = true ∧ required check_d13b2347e786_15 e :=
  recorded_iff check_d13b2347e786_15 e
example : tests check_d13b2347e786_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914fddf00d2b8d
原文节选
第四十九条（节选）　对负有责任的单位负责人和直接责任人，由有关机关依法处理。
明列经办方与办理记录
-/
def check_3e211e1dfab8_49 : Rule :=
  ⟨"对负有责任的单位负责人和直接责任人，", "有关机关", .listed, "依法处理"⟩
theorem rule_3e211e1dfab8_49 (e : Evidence) :
    recorded check_3e211e1dfab8_49 e = true ↔ e.inScope check_3e211e1dfab8_49.context = true ∧
      e.sameMatter = true ∧ required check_3e211e1dfab8_49 e :=
  recorded_iff check_3e211e1dfab8_49 e
example : tests check_3e211e1dfab8_49 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《宁夏回族自治区邮政条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612836187f75fa
原文节选
第十二条（节选）　因建设需要，征收邮政普遍服务营业场所、服务网点或者相关邮政设施的，征收单位应当与当地邮政企业协商，在保证邮政通信正常进行的前提下，按照不少于原有面积的原则就近安置，所需费用由征收单位承担。
明列经办方与办理记录
-/
def check_4014c059d9c5_12 : Rule :=
  ⟨"因建设需要，征收邮政普遍服务营业场所、服务网点或者相关邮政设施的，征收单位应当与当地邮政企业协商，在保证邮政通信正常进行的前提下，按照不少于原有面积的原则就近安置，所需费用", "征收单位", .listed, "承担"⟩
theorem rule_4014c059d9c5_12 (e : Evidence) :
    recorded check_4014c059d9c5_12 e = true ↔ e.inScope check_4014c059d9c5_12.context = true ∧
      e.sameMatter = true ∧ required check_4014c059d9c5_12 e :=
  recorded_iff check_4014c059d9c5_12 e
example : tests check_4014c059d9c5_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
