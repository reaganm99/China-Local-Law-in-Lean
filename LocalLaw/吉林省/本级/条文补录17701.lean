import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第二十一条（节选）　通过本省审定的主要农作物品种，省农作物品种审定委员会应当颁发品种审定证书，并由省人民政府农业农村主管部门公告，可以在适宜的生态区域推广。
相邻行为分别核对义务与可选行为
-/
def check_77ac511e913e_21 : Rule :=
  ⟨⟨"通过本省审定的主要农作物品种，省农作物品种审定委员会", .duty, "颁发品种审定证书，并由省人民政府农业农村主管部门公告"⟩, ⟨"", .option, "在适宜的生态区域推广"⟩⟩
theorem rule_77ac511e913e_21 (a b : Evidence) :
    review check_77ac511e913e_21 a b =
      (interpret check_77ac511e913e_21.first.mode .yes, interpret check_77ac511e913e_21.second.mode .yes) ↔
      (a.applies check_77ac511e913e_21.first = .yes ∧ a.occurrence check_77ac511e913e_21.first = .yes) ∧
      (b.applies check_77ac511e913e_21.second = .yes ∧ b.occurrence check_77ac511e913e_21.second = .yes) :=
  review_iff check_77ac511e913e_21 a b
example : tests check_77ac511e913e_21 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《吉林省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017451c64d680f91
原文节选
第三十二条（节选）　人民法院在立案时，应当向当事人书面告知诉讼风险及纠纷的多元化解途径，引导当事人选择适宜的纠纷化解途径，但应当充分保障当事人的诉讼权利。
相邻行为分别核对义务与义务
-/
def check_7e9aa5386f95_32 : Rule :=
  ⟨⟨"人民法院在立案时，", .duty, "向当事人书面告知诉讼风险及纠纷的多元化解途径，引导当事人选择适宜的纠纷化解途径"⟩, ⟨"但", .duty, "充分保障当事人的诉讼权利"⟩⟩
theorem rule_7e9aa5386f95_32 (a b : Evidence) :
    review check_7e9aa5386f95_32 a b =
      (interpret check_7e9aa5386f95_32.first.mode .yes, interpret check_7e9aa5386f95_32.second.mode .yes) ↔
      (a.applies check_7e9aa5386f95_32.first = .yes ∧ a.occurrence check_7e9aa5386f95_32.first = .yes) ∧
      (b.applies check_7e9aa5386f95_32.second = .yes ∧ b.occurrence check_7e9aa5386f95_32.second = .yes) :=
  review_iff check_7e9aa5386f95_32 a b
example : tests check_7e9aa5386f95_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第四十六条（节选）　旅行社在旅游活动中指定具体购物场所和安排另行付费旅游项目，应当按照诚实信用、自愿平等、协商一致的原则，与旅游者订立书面合同，但不得影响其他不参加相关活动的旅游者的行程安排。
相邻行为分别核对义务与禁止
-/
def check_919056f00d1e_46 : Rule :=
  ⟨⟨"旅行社在旅游活动中指定具体购物场所和安排另行付费旅游项目，", .duty, "按照诚实信用、自愿平等、协商一致的原则，与旅游者订立书面合同"⟩, ⟨"但", .ban, "影响其他不参加相关活动的旅游者的行程安排"⟩⟩
theorem rule_919056f00d1e_46 (a b : Evidence) :
    review check_919056f00d1e_46 a b =
      (interpret check_919056f00d1e_46.first.mode .yes, interpret check_919056f00d1e_46.second.mode .yes) ↔
      (a.applies check_919056f00d1e_46.first = .yes ∧ a.occurrence check_919056f00d1e_46.first = .yes) ∧
      (b.applies check_919056f00d1e_46.second = .yes ∧ b.occurrence check_919056f00d1e_46.second = .yes) :=
  review_iff check_919056f00d1e_46 a b
example : tests check_919056f00d1e_46 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省气象信息服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef3ef81812745
原文节选
第四条（节选）　气象信息服务应当以公益性为主，在确保无偿提供公益性气象信息服务的前提下，可以依法开展气象信息有偿服务。
相邻行为分别核对义务与可选行为
-/
def check_948b9a0cbd3d_4 : Rule :=
  ⟨⟨"气象信息服务", .duty, "以公益性为主，在确保无偿提供公益性气象信息服务的前提下"⟩, ⟨"", .option, "依法开展气象信息有偿服务"⟩⟩
theorem rule_948b9a0cbd3d_4 (a b : Evidence) :
    review check_948b9a0cbd3d_4 a b =
      (interpret check_948b9a0cbd3d_4.first.mode .yes, interpret check_948b9a0cbd3d_4.second.mode .yes) ↔
      (a.applies check_948b9a0cbd3d_4.first = .yes ∧ a.occurrence check_948b9a0cbd3d_4.first = .yes) ∧
      (b.applies check_948b9a0cbd3d_4.second = .yes ∧ b.occurrence check_948b9a0cbd3d_4.second = .yes) :=
  review_iff check_948b9a0cbd3d_4 a b
example : tests check_948b9a0cbd3d_4 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十条（节选）　国家和省拨付的禁毒经费应当专款专用，市、县人民政府不得挪用、截留。
相邻行为分别核对义务与禁止
-/
def check_d544f69c1a05_30 : Rule :=
  ⟨⟨"国家和省拨付的禁毒经费", .duty, "专款专用"⟩, ⟨"市、县人民政府", .ban, "挪用、截留"⟩⟩
theorem rule_d544f69c1a05_30 (a b : Evidence) :
    review check_d544f69c1a05_30 a b =
      (interpret check_d544f69c1a05_30.first.mode .yes, interpret check_d544f69c1a05_30.second.mode .yes) ↔
      (a.applies check_d544f69c1a05_30.first = .yes ∧ a.occurrence check_d544f69c1a05_30.first = .yes) ∧
      (b.applies check_d544f69c1a05_30.second = .yes ∧ b.occurrence check_d544f69c1a05_30.second = .yes) :=
  review_iff check_d544f69c1a05_30 a b
example : tests check_d544f69c1a05_30 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5f2a84d70b06
原文节选
第三十三条（节选）　山区、半山区的草山、草坡应当合理开发和利用，在符合相关法律法规的前提下，可以在林间、林下的草地进行放牧和采草。
相邻行为分别核对义务与可选行为
-/
def check_85509be71e2d_33 : Rule :=
  ⟨⟨"山区、半山区的草山、草坡", .duty, "合理开发和利用，在符合相关法律法规的前提下"⟩, ⟨"", .option, "在林间、林下的草地进行放牧和采草"⟩⟩
theorem rule_85509be71e2d_33 (a b : Evidence) :
    review check_85509be71e2d_33 a b =
      (interpret check_85509be71e2d_33.first.mode .yes, interpret check_85509be71e2d_33.second.mode .yes) ↔
      (a.applies check_85509be71e2d_33.first = .yes ∧ a.occurrence check_85509be71e2d_33.first = .yes) ∧
      (b.applies check_85509be71e2d_33.second = .yes ∧ b.occurrence check_85509be71e2d_33.second = .yes) :=
  review_iff check_85509be71e2d_33 a b
example : tests check_85509be71e2d_33 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《吉林省药品管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ade3635b6225
原文节选
第三十六条（节选）　有关单位和个人应当予以配合，不得拒绝和隐瞒。
相邻行为分别核对义务与禁止
-/
def check_2ec210b2fe84_36 : Rule :=
  ⟨⟨"有关单位和个人", .duty, "予以配合"⟩, ⟨"", .ban, "拒绝和隐瞒"⟩⟩
theorem rule_2ec210b2fe84_36 (a b : Evidence) :
    review check_2ec210b2fe84_36 a b =
      (interpret check_2ec210b2fe84_36.first.mode .yes, interpret check_2ec210b2fe84_36.second.mode .yes) ↔
      (a.applies check_2ec210b2fe84_36.first = .yes ∧ a.occurrence check_2ec210b2fe84_36.first = .yes) ∧
      (b.applies check_2ec210b2fe84_36.second = .yes ∧ b.occurrence check_2ec210b2fe84_36.second = .yes) :=
  review_iff check_2ec210b2fe84_36 a b
example : tests check_2ec210b2fe84_36 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第二十条（节选）　客运从业人员应当具备与其工作岗位相适应的知识和技能，上岗时应当穿着统一的工作服装，佩带统一的标志。
相邻行为分别核对义务与义务
-/
def check_116a26f32e0c_20 : Rule :=
  ⟨⟨"客运从业人员", .duty, "具备与其工作岗位相适应的知识和技能"⟩, ⟨"上岗时", .duty, "穿着统一的工作服装，佩带统一的标志"⟩⟩
theorem rule_116a26f32e0c_20 (a b : Evidence) :
    review check_116a26f32e0c_20 a b =
      (interpret check_116a26f32e0c_20.first.mode .yes, interpret check_116a26f32e0c_20.second.mode .yes) ↔
      (a.applies check_116a26f32e0c_20.first = .yes ∧ a.occurrence check_116a26f32e0c_20.first = .yes) ∧
      (b.applies check_116a26f32e0c_20.second = .yes ∧ b.occurrence check_116a26f32e0c_20.second = .yes) :=
  review_iff check_116a26f32e0c_20 a b
example : tests check_116a26f32e0c_20 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十一条（节选）　承包、租赁、股份合作等经营集体森林、林木、林地的都应当签定书面合同，合同期限依主导利用目标林种、树种计算，至少一个轮伐期，期满，可以申请续期。
相邻行为分别核对义务与可选行为
-/
def check_97747815740f_11 : Rule :=
  ⟨⟨"承包、租赁、股份合作等经营集体森林、林木、林地的都", .duty, "签定书面合同，合同期限依主导利用目标林种、树种计算，至少一个轮伐期，期满"⟩, ⟨"", .option, "申请续期"⟩⟩
theorem rule_97747815740f_11 (a b : Evidence) :
    review check_97747815740f_11 a b =
      (interpret check_97747815740f_11.first.mode .yes, interpret check_97747815740f_11.second.mode .yes) ↔
      (a.applies check_97747815740f_11.first = .yes ∧ a.occurrence check_97747815740f_11.first = .yes) ∧
      (b.applies check_97747815740f_11.second = .yes ∧ b.occurrence check_97747815740f_11.second = .yes) :=
  review_iff check_97747815740f_11 a b
example : tests check_97747815740f_11 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第八条（节选）　对违反预算法律、法规的行为，有权向其他有关国家机关进行检举，任何组织或者个人不得阻挠和打击报复。
相邻行为分别核对权利与禁止
-/
def check_18f635aab24a_8 : Rule :=
  ⟨⟨"对违反预算法律、法规的行为，", .right, "向其他有关国家机关进行检举"⟩, ⟨"任何组织或者个人", .ban, "阻挠和打击报复"⟩⟩
theorem rule_18f635aab24a_8 (a b : Evidence) :
    review check_18f635aab24a_8 a b =
      (interpret check_18f635aab24a_8.first.mode .yes, interpret check_18f635aab24a_8.second.mode .yes) ↔
      (a.applies check_18f635aab24a_8.first = .yes ∧ a.occurrence check_18f635aab24a_8.first = .yes) ∧
      (b.applies check_18f635aab24a_8.second = .yes ∧ b.occurrence check_18f635aab24a_8.second = .yes) :=
  review_iff check_18f635aab24a_8 a b
example : tests check_18f635aab24a_8 =
    [.exercised, .notSeen, .notExercised, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .exercised] := by rfl

end LocalLaw.Supplement
