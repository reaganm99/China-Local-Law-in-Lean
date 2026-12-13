import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《梧州市中心城区绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187fa700e2d0d7b
原文节选
第十九条（节选）　本市绿地建设按照下列规定分工负责：（一）城市公园绿地由城市绿化行政主管部门负责组织建设；广场用地、防护绿地以及区域绿地由负责后期管理养护的主管部门负责组织建设；（二）城市道路、桥梁、防汛等建设项目附属绿地的绿化建设，由项目建设单位负责；（三）新建、扩建、改建的居住区附属绿地的绿化建设，由建设单位负责；（四）单位附属绿地和单位管界内防护绿地的绿化建设，由该单位负责。
连续编号分项核对·列举事项的分项归属
-/
def check_2f3a3e84ee96_19 : Rule :=
  ⟨"本市绿地建设按照下列规定分工负责：", .candidate, ["城市公园绿地由城市绿化行政主管部门负责组织建设；广场用地、防护绿地以及区域绿地由负责后期管理养护的主管部门负责组织建设", "城市道路、桥梁、防汛等建设项目附属绿地的绿化建设，由项目建设单位负责", "新建、扩建、改建的居住区附属绿地的绿化建设，由建设单位负责", "单位附属绿地和单位管界内防护绿地的绿化建设，由该单位负责"]⟩
theorem rule_2f3a3e84ee96_19 (e : Evidence) :
    confirmed check_2f3a3e84ee96_19 e = true ↔ e.sameCase = true ∧ e.common check_2f3a3e84ee96_19.head = .yes ∧
      (∃ s ∈ check_2f3a3e84ee96_19.items, matched check_2f3a3e84ee96_19 e s = true) ∧
      (requiresAll check_2f3a3e84ee96_19.mode = true → ∀ s ∈ check_2f3a3e84ee96_19.items, accounted check_2f3a3e84ee96_19 e s = true) :=
  confirmed_iff check_2f3a3e84ee96_19 e
set_option maxRecDepth 4096 in
example : tests check_2f3a3e84ee96_19 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《梧州市藤县狮舞传承发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198caee829e547b
原文节选
第三条（节选）　本条例所称藤县狮舞，是指已获得国家批准列入国家级非物质文化遗产代表性项目，由藤县人民世代相传，集舞蹈、音乐、美术、体育等元素于一体并成为其文化遗产组成部分的各种传统文化表现形式，以及相关的实物和场所，包括：（一）藤县狮舞传统技艺、高桩技艺；（二）藤县狮头彩扎技艺；（三）藤县狮舞民间习俗和传说；（四）与藤县狮舞相关的传统建筑、服饰、道具、器具；（五）与藤县狮舞相关的重要档案、文献、手稿、视听资料。
连续编号分项核对·列举事项的分项归属
-/
def check_e83b47643908_3 : Rule :=
  ⟨"本条例所称藤县狮舞，是指已获得国家批准列入国家级非物质文化遗产代表性项目，由藤县人民世代相传，集舞蹈、音乐、美术、体育等元素于一体并成为其文化遗产组成部分的各种传统文化表现形式，以及相关的实物和场所，包括：", .candidate, ["藤县狮舞传统技艺、高桩技艺", "藤县狮头彩扎技艺", "藤县狮舞民间习俗和传说", "与藤县狮舞相关的传统建筑、服饰、道具、器具", "与藤县狮舞相关的重要档案、文献、手稿、视听资料"]⟩
theorem rule_e83b47643908_3 (e : Evidence) :
    confirmed check_e83b47643908_3 e = true ↔ e.sameCase = true ∧ e.common check_e83b47643908_3.head = .yes ∧
      (∃ s ∈ check_e83b47643908_3.items, matched check_e83b47643908_3 e s = true) ∧
      (requiresAll check_e83b47643908_3.mode = true → ∀ s ∈ check_e83b47643908_3.items, accounted check_e83b47643908_3 e s = true) :=
  confirmed_iff check_e83b47643908_3 e
set_option maxRecDepth 4096 in
example : tests check_e83b47643908_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
