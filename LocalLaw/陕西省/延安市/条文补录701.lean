import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《延安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f80b5d9df4865
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当将养犬管理纳入基层社会治理体系，组织协调村民委员会、居民委员会做好本辖区流浪犬的控制和处置，配合做好本辖区犬只的免疫、登记等工作。
乡镇和街道职责
-/
def check_72b2bba249e7_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将养犬管理纳入基层社会治理体系，组织协调村民委员会、居民委员会做好本辖区流浪犬的控制和处置，配合做好本辖区犬只的免疫、登记等工作", false⟩
theorem rule_72b2bba249e7_4 (xs : List Entry) :
    review check_72b2bba249e7_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72b2bba249e7_4 x :=
  witness _ _
example : tests check_72b2bba249e7_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市农村供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16145df80043f
原文节选
第十六条（节选）　任何单位和个人不得擅自改装、拆除、迁移农村供水设施。
普遍禁止
-/
def check_0f646405c291_16 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、拆除、迁移农村供水设施", true⟩
theorem rule_0f646405c291_16 (xs : List Entry) :
    review check_0f646405c291_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0f646405c291_16 x :=
  witness _ _
example : tests check_0f646405c291_16 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市农村集体聚餐食品安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bc2eb1b355d
原文节选
第五条（节选）　村民委员会、居民委员会应当加强集体聚餐食品安全的自律管理，协助乡（镇）人民政府、街道办事处及市场监督管理部门做好食品安全管理工作，开展食品安全宣传，增强食品安全意识。
村居委员会职责
-/
def check_0cfe4cb3aca7_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "加强集体聚餐食品安全的自律管理，协助乡（镇）人民政府、街道办事处及市场监督管理部门做好食品安全管理工作，开展食品安全宣传，增强食品安全意识", false⟩
theorem rule_0cfe4cb3aca7_5 (xs : List Entry) :
    review check_0cfe4cb3aca7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0cfe4cb3aca7_5 x :=
  witness _ _
example : tests check_0cfe4cb3aca7_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd670eb9138db
原文节选
第四十七条（节选）　任何单位和个人不得在城市建成区内的道路、广场等公共场所焚烧冥品。
普遍禁止
-/
def check_9baf11b4df71_47 : Rule := ⟨.publicActors, "任何单位和个人", "在城市建成区内的道路、广场等公共场所焚烧冥品", true⟩
theorem rule_9baf11b4df71_47 (xs : List Entry) :
    review check_9baf11b4df71_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9baf11b4df71_47 x :=
  witness _ _
example : tests check_9baf11b4df71_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当明确机构和人员，协助做好本辖区内革命旧址保护、管理和利用工作。
乡镇和街道职责
-/
def check_424ec1f04578_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "明确机构和人员，协助做好本辖区内革命旧址保护、管理和利用工作", false⟩
theorem rule_424ec1f04578_3 (xs : List Entry) :
    review check_424ec1f04578_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_424ec1f04578_3 x :=
  witness _ _
example : tests check_424ec1f04578_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市实施《陕西省延安革命旧址保护条例》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301760984b8263b7b
原文节选
第三十二条（节选）　任何单位和个人不得随意破坏、占用及荒置未核定公布为文物保护单位的革命旧址。
普遍禁止
-/
def check_424ec1f04578_32 : Rule := ⟨.publicActors, "任何单位和个人", "随意破坏、占用及荒置未核定公布为文物保护单位的革命旧址", true⟩
theorem rule_424ec1f04578_32 (xs : List Entry) :
    review check_424ec1f04578_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_424ec1f04578_32 x :=
  witness _ _
example : tests check_424ec1f04578_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第七条（节选）　村民委员会、居民委员会应当将延河流域水污染防治工作纳入村规民约、居民公约，加强河道日常巡查，及时向乡（镇）人民政府、街道办事处报告水污染隐患和行为。
村居委员会职责
-/
def check_58458c5574c3_7 : Rule := ⟨.committees, "村民委员会、居民委员会", "将延河流域水污染防治工作纳入村规民约、居民公约，加强河道日常巡查，及时向乡（镇）人民政府、街道办事处报告水污染隐患和行为", false⟩
theorem rule_58458c5574c3_7 (xs : List Entry) :
    review check_58458c5574c3_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58458c5574c3_7 x :=
  witness _ _
example : tests check_58458c5574c3_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市延河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd6714bc5357d
原文节选
第三十一条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、遗撒污泥以及污油泥。
普遍禁止
-/
def check_58458c5574c3_31 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、遗撒污泥以及污油泥", true⟩
theorem rule_58458c5574c3_31 (xs : List Entry) :
    review check_58458c5574c3_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_58458c5574c3_31 x :=
  witness _ _
example : tests check_58458c5574c3_31 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd67133c34c03
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作纳入日常工作安排，明确机构和人员具体负责相关工作。
乡镇和街道职责
-/
def check_ba56def81081_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作纳入日常工作安排，明确机构和人员具体负责相关工作", false⟩
theorem rule_ba56def81081_5 (xs : List Entry) :
    review check_ba56def81081_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba56def81081_5 x :=
  witness _ _
example : tests check_ba56def81081_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当做好苹果产业高质量发展相关工作。
乡镇和街道职责
-/
def check_3cef652fa6bf_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好苹果产业高质量发展相关工作", false⟩
theorem rule_3cef652fa6bf_4 (xs : List Entry) :
    review check_3cef652fa6bf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3cef652fa6bf_4 x :=
  witness _ _
example : tests check_3cef652fa6bf_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市苹果产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b21497aa361c1
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当加强苹果技术人员队伍建设，稳定苹果产业技术人才队伍。
乡镇和街道职责
-/
def check_3cef652fa6bf_33 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "加强苹果技术人员队伍建设，稳定苹果产业技术人才队伍", false⟩
theorem rule_3cef652fa6bf_33 (xs : List Entry) :
    review check_3cef652fa6bf_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3cef652fa6bf_33 x :=
  witness _ _
example : tests check_3cef652fa6bf_33 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市陕北民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b214c3866642b
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当在职责范围内做好陕北民歌保护传承发展相关工作。
乡镇和街道职责
-/
def check_b33a8b7e0bf3_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "在职责范围内做好陕北民歌保护传承发展相关工作", false⟩
theorem rule_b33a8b7e0bf3_4 (xs : List Entry) :
    review check_b33a8b7e0bf3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b33a8b7e0bf3_4 x :=
  witness _ _
example : tests check_b33a8b7e0bf3_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《延安市非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8081817fa7f2c0017faa0837be05be
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助做好非物质文化遗产保护相关工作。
乡镇和街道职责
-/
def check_1a8d9de1585a_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好非物质文化遗产保护相关工作", false⟩
theorem rule_1a8d9de1585a_5 (xs : List Entry) :
    review check_1a8d9de1585a_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a8d9de1585a_5 x :=
  witness _ _
example : tests check_1a8d9de1585a_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
