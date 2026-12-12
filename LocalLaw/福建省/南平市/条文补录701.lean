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

/- 《南平市促进科技特派员工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4414b5724b03
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好本辖区内科技特派员需求征集、服务对接等工作，为科技特派员开展工作提供保障和支持。
乡镇和街道职责
-/
def check_1337f75b0e61_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内科技特派员需求征集、服务对接等工作，为科技特派员开展工作提供保障和支持", false⟩
theorem rule_1337f75b0e61_4 (xs : List Entry) :
    review check_1337f75b0e61_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1337f75b0e61_4 x :=
  witness _ _
example : tests check_1337f75b0e61_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助城市管理等部门，做好本辖区户外广告设施和招牌设置的日常监督管理工作。
乡镇和街道职责
-/
def check_2d0f699c5cce_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助城市管理等部门，做好本辖区户外广告设施和招牌设置的日常监督管理工作", false⟩
theorem rule_2d0f699c5cce_5 (xs : List Entry) :
    review check_2d0f699c5cce_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d0f699c5cce_5 x :=
  witness _ _
example : tests check_2d0f699c5cce_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传、教育、引导，将文明行为规范纳入村规民约、居民公约，协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_f5323bec3bc2_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传、教育、引导，将文明行为规范纳入村规民约、居民公约，协助做好文明行为促进相关工作", false⟩
theorem rule_f5323bec3bc2_5 (xs : List Entry) :
    review check_f5323bec3bc2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f5323bec3bc2_5 x :=
  witness _ _
example : tests check_f5323bec3bc2_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当按照规定职责做好本行政区域内河岸生态地保护管理的相关工作。
乡镇和街道职责
-/
def check_bbaf48241c89_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照规定职责做好本行政区域内河岸生态地保护管理的相关工作", false⟩
theorem rule_bbaf48241c89_3 (xs : List Entry) :
    review check_bbaf48241c89_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbaf48241c89_3 x :=
  witness _ _
example : tests check_bbaf48241c89_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第十一条（节选）　任何单位和个人不得擅自移动、损毁、掩盖标识牌。
普遍禁止
-/
def check_bbaf48241c89_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁、掩盖标识牌", true⟩
theorem rule_bbaf48241c89_11 (xs : List Entry) :
    review check_bbaf48241c89_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbaf48241c89_11 x :=
  witness _ _
example : tests check_bbaf48241c89_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市革命旧址保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e85f19c674c
原文节选
第五条（节选）　乡(镇)人民政府、街道办事处应当做好本辖区内革命旧址保护利用工作。
乡镇和街道职责
-/
def check_d39b0398f916_5 : Rule := ⟨.townAndStreet, "乡(镇)人民政府、街道办事处", "做好本辖区内革命旧址保护利用工作", false⟩
theorem rule_d39b0398f916_5 (xs : List Entry) :
    review check_d39b0398f916_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d39b0398f916_5 x :=
  witness _ _
example : tests check_d39b0398f916_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第十四条（节选）　任何单位和个人不得损毁、涂改或者擅自移动饮用水水源保护区地理界标、宣传牌、警示标志、隔离防护设施、应急设施。
普遍禁止
-/
def check_a11bec652210_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动饮用水水源保护区地理界标、宣传牌、警示标志、隔离防护设施、应急设施", true⟩
theorem rule_a11bec652210_14 (xs : List Entry) :
    review check_a11bec652210_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a11bec652210_14 x :=
  witness _ _
example : tests check_a11bec652210_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
