import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第四十四条（节选）　省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数可以多于应选人数，也可以同应选人数相等。
同句分段核对可选行为与可选行为
-/
def check_b84ce2eb02a2_44 : Rule :=
  ⟨⟨"省人民代表大会补选省人民代表大会常务委员会组成人员，省人民政府省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，全国人民代表大会代表时，候选人数", .option, "多于应选人数"⟩, ⟨"也", .option, "同应选人数相等"⟩⟩
theorem rule_b84ce2eb02a2_44 (a b : Evidence) :
    review check_b84ce2eb02a2_44 a b =
      (interpret check_b84ce2eb02a2_44.first.mode .yes, interpret check_b84ce2eb02a2_44.second.mode .yes) ↔
      (a.applies check_b84ce2eb02a2_44.first = .yes ∧ a.occurrence check_b84ce2eb02a2_44.first = .yes) ∧
      (b.applies check_b84ce2eb02a2_44.second = .yes ∧ b.occurrence check_b84ce2eb02a2_44.second = .yes) :=
  review_iff check_b84ce2eb02a2_44 a b
example : tests check_b84ce2eb02a2_44 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第三十二条（节选）　货运车辆应当按照超限检测指示标志或者交通运输综合行政执法人员的指挥接受超限检测，承运人应当出示道路运输证、从业资格证、驾驶证、机动车行驶证。
同句分段核对义务与义务
-/
def check_15f3f914075c_32 : Rule :=
  ⟨⟨"货运车辆", .duty, "按照超限检测指示标志或者交通运输综合行政执法人员的指挥接受超限检测"⟩, ⟨"承运人", .duty, "出示道路运输证、从业资格证、驾驶证、机动车行驶证"⟩⟩
theorem rule_15f3f914075c_32 (a b : Evidence) :
    review check_15f3f914075c_32 a b =
      (interpret check_15f3f914075c_32.first.mode .yes, interpret check_15f3f914075c_32.second.mode .yes) ↔
      (a.applies check_15f3f914075c_32.first = .yes ∧ a.occurrence check_15f3f914075c_32.first = .yes) ∧
      (b.applies check_15f3f914075c_32.second = .yes ∧ b.occurrence check_15f3f914075c_32.second = .yes) :=
  review_iff check_15f3f914075c_32 a b
example : tests check_15f3f914075c_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a047538ed6334e
原文节选
第三十八条（节选）　工会应当监督、检查职工大会或者职工代表大会决议的执行，对发现的问题应当向企业、事业单位、社会组织提出意见或者建议，并报告上级工会。
同句分段核对义务与义务
-/
def check_caa763980188_38 : Rule :=
  ⟨⟨"工会", .duty, "监督、检查职工大会或者职工代表大会决议的执行"⟩, ⟨"对发现的问题", .duty, "向企业、事业单位、社会组织提出意见或者建议，并报告上级工会"⟩⟩
theorem rule_caa763980188_38 (a b : Evidence) :
    review check_caa763980188_38 a b =
      (interpret check_caa763980188_38.first.mode .yes, interpret check_caa763980188_38.second.mode .yes) ↔
      (a.applies check_caa763980188_38.first = .yes ∧ a.occurrence check_caa763980188_38.first = .yes) ∧
      (b.applies check_caa763980188_38.second = .yes ∧ b.occurrence check_caa763980188_38.second = .yes) :=
  review_iff check_caa763980188_38 a b
example : tests check_caa763980188_38 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第七条（节选）　村民委员会成员中，应当有妇女成员，多民族村民居住的村应当有人数较少的民族的成员。
同句分段核对义务与义务
-/
def check_655de84c6799_7 : Rule :=
  ⟨⟨"村民委员会成员中，", .duty, "有妇女成员"⟩, ⟨"多民族村民居住的村", .duty, "有人数较少的民族的成员"⟩⟩
theorem rule_655de84c6799_7 (a b : Evidence) :
    review check_655de84c6799_7 a b =
      (interpret check_655de84c6799_7.first.mode .yes, interpret check_655de84c6799_7.second.mode .yes) ↔
      (a.applies check_655de84c6799_7.first = .yes ∧ a.occurrence check_655de84c6799_7.first = .yes) ∧
      (b.applies check_655de84c6799_7.second = .yes ∧ b.occurrence check_655de84c6799_7.second = .yes) :=
  review_iff check_655de84c6799_7 a b
example : tests check_655de84c6799_7 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第十九条（节选）　国有旅游资源经营权可以依法有偿出让，出让应当通过招标、拍卖等方式进行。
同句分段核对可选行为与义务
-/
def check_6b7d01b36648_19 : Rule :=
  ⟨⟨"国有旅游资源经营权", .option, "依法有偿出让"⟩, ⟨"出让", .duty, "通过招标、拍卖等方式进行"⟩⟩
theorem rule_6b7d01b36648_19 (a b : Evidence) :
    review check_6b7d01b36648_19 a b =
      (interpret check_6b7d01b36648_19.first.mode .yes, interpret check_6b7d01b36648_19.second.mode .yes) ↔
      (a.applies check_6b7d01b36648_19.first = .yes ∧ a.occurrence check_6b7d01b36648_19.first = .yes) ∧
      (b.applies check_6b7d01b36648_19.second = .yes ∧ b.occurrence check_6b7d01b36648_19.second = .yes) :=
  review_iff check_6b7d01b36648_19 a b
example : tests check_6b7d01b36648_19 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第十七条（节选）　“四荒”地使用权可以依法继承、转让或者转租，还可以抵押。
同句分段核对可选行为与可选行为
-/
def check_485e4db4bdc5_17 : Rule :=
  ⟨⟨"“四荒”地使用权", .option, "依法继承、转让或者转租"⟩, ⟨"还", .option, "抵押"⟩⟩
theorem rule_485e4db4bdc5_17 (a b : Evidence) :
    review check_485e4db4bdc5_17 a b =
      (interpret check_485e4db4bdc5_17.first.mode .yes, interpret check_485e4db4bdc5_17.second.mode .yes) ↔
      (a.applies check_485e4db4bdc5_17.first = .yes ∧ a.occurrence check_485e4db4bdc5_17.first = .yes) ∧
      (b.applies check_485e4db4bdc5_17.second = .yes ∧ b.occurrence check_485e4db4bdc5_17.second = .yes) :=
  review_iff check_485e4db4bdc5_17 a b
example : tests check_485e4db4bdc5_17 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
