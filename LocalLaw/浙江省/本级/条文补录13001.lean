import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《浙江省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d83ff2fe5d3e
原文节选
第四十五条（节选）　补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表的时候，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_c378060d1ceb_45 : Rule :=
  ⟨⟨"补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长和本省出席全国人民代表大会代表的时候，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_c378060d1ceb_45 (a b : Evidence) :
    review check_c378060d1ceb_45 a b =
      (interpret check_c378060d1ceb_45.first.mode .yes, interpret check_c378060d1ceb_45.second.mode .yes) ↔
      (a.applies check_c378060d1ceb_45.first = .yes ∧ a.occurrence check_c378060d1ceb_45.first = .yes) ∧
      (b.applies check_c378060d1ceb_45.second = .yes ∧ b.occurrence check_c378060d1ceb_45.second = .yes) :=
  review_iff check_c378060d1ceb_45 a b
example : tests check_c378060d1ceb_45 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《浙江省保障“最多跑一次”改革规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c05ff3a42adf
原文节选
第四十二条（节选）　设区的市、县（市、区）人民政府应当依托浙江政务服务网建立统一平台负责受理各类政务咨询和投诉、举报，统一受理电话号码、网站等信息应当向社会公布。
同句分段核对义务与义务
-/
def check_75335300d542_42 : Rule :=
  ⟨⟨"设区的市、县（市、区）人民政府", .duty, "依托浙江政务服务网建立统一平台负责受理各类政务咨询和投诉、举报"⟩, ⟨"统一受理电话号码、网站等信息", .duty, "向社会公布"⟩⟩
theorem rule_75335300d542_42 (a b : Evidence) :
    review check_75335300d542_42 a b =
      (interpret check_75335300d542_42.first.mode .yes, interpret check_75335300d542_42.second.mode .yes) ↔
      (a.applies check_75335300d542_42.first = .yes ∧ a.occurrence check_75335300d542_42.first = .yes) ∧
      (b.applies check_75335300d542_42.second = .yes ∧ b.occurrence check_75335300d542_42.second = .yes) :=
  review_iff check_75335300d542_42 a b
example : tests check_75335300d542_42 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《浙江省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b37af5e6921de
原文节选
第三十二条（节选）　国有独资公司、国有控股的公司、两个以上的国有企业或者其他两个以上的国有投资主体投资设立的有限责任公司，其董事会成员中应当有公司职工代表；其他有限责任公司、股份有限公司董事会成员中可以有公司职工代表。
同句分段核对义务与可选行为
-/
def check_685ed0246023_32 : Rule :=
  ⟨⟨"国有独资公司、国有控股的公司、两个以上的国有企业或者其他两个以上的国有投资主体投资设立的有限责任公司，其董事会成员中", .duty, "有公司职工代表"⟩, ⟨"其他有限责任公司、股份有限公司董事会成员中", .option, "有公司职工代表"⟩⟩
theorem rule_685ed0246023_32 (a b : Evidence) :
    review check_685ed0246023_32 a b =
      (interpret check_685ed0246023_32.first.mode .yes, interpret check_685ed0246023_32.second.mode .yes) ↔
      (a.applies check_685ed0246023_32.first = .yes ∧ a.occurrence check_685ed0246023_32.first = .yes) ∧
      (b.applies check_685ed0246023_32.second = .yes ∧ b.occurrence check_685ed0246023_32.second = .yes) :=
  review_iff check_685ed0246023_32 a b
example : tests check_685ed0246023_32 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《浙江省广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741f74a48a7028
原文节选
第十条（节选）　保健食品以外的其他食品广告不得宣传其具有特定保健功能，也不得借助宣传某些成分的作用明示或者暗示其具有特定保健功能。
同句分段核对禁止与禁止
-/
def check_f88a3c505d39_10 : Rule :=
  ⟨⟨"保健食品以外的其他食品广告", .ban, "宣传其具有特定保健功能"⟩, ⟨"也", .ban, "借助宣传某些成分的作用明示或者暗示其具有特定保健功能"⟩⟩
theorem rule_f88a3c505d39_10 (a b : Evidence) :
    review check_f88a3c505d39_10 a b =
      (interpret check_f88a3c505d39_10.first.mode .yes, interpret check_f88a3c505d39_10.second.mode .yes) ↔
      (a.applies check_f88a3c505d39_10.first = .yes ∧ a.occurrence check_f88a3c505d39_10.first = .yes) ∧
      (b.applies check_f88a3c505d39_10.second = .yes ∧ b.occurrence check_f88a3c505d39_10.second = .yes) :=
  review_iff check_f88a3c505d39_10 a b
example : tests check_f88a3c505d39_10 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

/- 《浙江省村经济合作社组织条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176191cc4e6458b
原文节选
第三十一条（节选）　以威胁、贿赂、伪造选票等不正当手段，妨害社员行使选举权、被选举权，破坏村经济合作社选举的，社员有权向各级人民政府及其有关主管部门举报，有关机关应当负责调查并依法处理。
同句分段核对权利与义务
-/
def check_edb23f184acc_31 : Rule :=
  ⟨⟨"以威胁、贿赂、伪造选票等不正当手段，妨害社员行使选举权、被选举权，破坏村经济合作社选举的，社员", .right, "向各级人民政府及其有关主管部门举报"⟩, ⟨"有关机关", .duty, "负责调查并依法处理"⟩⟩
theorem rule_edb23f184acc_31 (a b : Evidence) :
    review check_edb23f184acc_31 a b =
      (interpret check_edb23f184acc_31.first.mode .yes, interpret check_edb23f184acc_31.second.mode .yes) ↔
      (a.applies check_edb23f184acc_31.first = .yes ∧ a.occurrence check_edb23f184acc_31.first = .yes) ∧
      (b.applies check_edb23f184acc_31.second = .yes ∧ b.occurrence check_edb23f184acc_31.second = .yes) :=
  review_iff check_edb23f184acc_31 a b
example : tests check_edb23f184acc_31 =
    [.exercised, .absent, .notExercised, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .exercised] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第九条（节选）　省、市、县（市、区）应当积极培养、选拔残疾人干部，各级残疾人联合会应当安排一定数量的残疾人干部。
同句分段核对义务与义务
-/
def check_b8ea50ba8504_9 : Rule :=
  ⟨⟨"省、市、县（市、区）", .duty, "积极培养、选拔残疾人干部"⟩, ⟨"各级残疾人联合会", .duty, "安排一定数量的残疾人干部"⟩⟩
theorem rule_b8ea50ba8504_9 (a b : Evidence) :
    review check_b8ea50ba8504_9 a b =
      (interpret check_b8ea50ba8504_9.first.mode .yes, interpret check_b8ea50ba8504_9.second.mode .yes) ↔
      (a.applies check_b8ea50ba8504_9.first = .yes ∧ a.occurrence check_b8ea50ba8504_9.first = .yes) ∧
      (b.applies check_b8ea50ba8504_9.second = .yes ∧ b.occurrence check_b8ea50ba8504_9.second = .yes) :=
  review_iff check_b8ea50ba8504_9 a b
example : tests check_b8ea50ba8504_9 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《浙江省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b913bff0e4202
原文节选
第五十六条（节选）　业主未按物业服务合同约定交纳物业服务费的，业主委员会应当督促该业主交纳，物业服务人可以依法申请仲裁或者提起诉讼。
同句分段核对义务与可选行为
-/
def check_5c9164b4ade8_56 : Rule :=
  ⟨⟨"业主未按物业服务合同约定交纳物业服务费的，业主委员会", .duty, "督促该业主交纳"⟩, ⟨"物业服务人", .option, "依法申请仲裁或者提起诉讼"⟩⟩
theorem rule_5c9164b4ade8_56 (a b : Evidence) :
    review check_5c9164b4ade8_56 a b =
      (interpret check_5c9164b4ade8_56.first.mode .yes, interpret check_5c9164b4ade8_56.second.mode .yes) ↔
      (a.applies check_5c9164b4ade8_56.first = .yes ∧ a.occurrence check_5c9164b4ade8_56.first = .yes) ∧
      (b.applies check_5c9164b4ade8_56.second = .yes ∧ b.occurrence check_5c9164b4ade8_56.second = .yes) :=
  review_iff check_5c9164b4ade8_56 a b
example : tests check_5c9164b4ade8_56 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《浙江省违法建筑处置规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d8aa02016d
原文节选
第十七条（节选）　强制拆除公告可以在违法建筑及其周围张贴，也可以通过新闻媒体发布。
同句分段核对可选行为与可选行为
-/
def check_da4b94333363_17 : Rule :=
  ⟨⟨"强制拆除公告", .option, "在违法建筑及其周围张贴"⟩, ⟨"也", .option, "通过新闻媒体发布"⟩⟩
theorem rule_da4b94333363_17 (a b : Evidence) :
    review check_da4b94333363_17 a b =
      (interpret check_da4b94333363_17.first.mode .yes, interpret check_da4b94333363_17.second.mode .yes) ↔
      (a.applies check_da4b94333363_17.first = .yes ∧ a.occurrence check_da4b94333363_17.first = .yes) ∧
      (b.applies check_da4b94333363_17.second = .yes ∧ b.occurrence check_da4b94333363_17.second = .yes) :=
  review_iff check_da4b94333363_17 a b
example : tests check_da4b94333363_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《浙江省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45809346e
原文节选
第四十条（节选）　在开展非物质文化遗产考察、采访和其他相关活动中，不得非法占有、损毁非物质文化遗产的资料、实物，不得侵害非物质文化遗产权利人的合法权益。
同句分段核对禁止与禁止
-/
def check_27d97e437ab1_40 : Rule :=
  ⟨⟨"在开展非物质文化遗产考察、采访和其他相关活动中，", .ban, "非法占有、损毁非物质文化遗产的资料、实物"⟩, ⟨"", .ban, "侵害非物质文化遗产权利人的合法权益"⟩⟩
theorem rule_27d97e437ab1_40 (a b : Evidence) :
    review check_27d97e437ab1_40 a b =
      (interpret check_27d97e437ab1_40.first.mode .yes, interpret check_27d97e437ab1_40.second.mode .yes) ↔
      (a.applies check_27d97e437ab1_40.first = .yes ∧ a.occurrence check_27d97e437ab1_40.first = .yes) ∧
      (b.applies check_27d97e437ab1_40.second = .yes ∧ b.occurrence check_27d97e437ab1_40.second = .yes) :=
  review_iff check_27d97e437ab1_40 a b
example : tests check_27d97e437ab1_40 =
    [.breach, .notSeen, .notSeen, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .breach] := by rfl

end LocalLaw.Supplement
