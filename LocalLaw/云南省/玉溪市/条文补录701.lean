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

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第九条（节选）　乡（镇）人民政府、街道办事处应当对村庄规划的实施进行日常巡查和监督管理。
乡镇和街道职责
-/
def check_2d4b794c1475_9 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "对村庄规划的实施进行日常巡查和监督管理", false⟩
theorem rule_2d4b794c1475_9 (xs : List Entry) :
    review check_2d4b794c1475_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_9 x :=
  witness _ _
example : tests check_2d4b794c1475_9 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十五条（节选）　乡（镇）人民政府、街道办事处应当指导村（居）民委员会发挥村规民约、居民公约自我管理、自我服务、自我教育、自我监督的作用。
乡镇和街道职责
-/
def check_2d4b794c1475_15 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "指导村（居）民委员会发挥村规民约、居民公约自我管理、自我服务、自我教育、自我监督的作用", false⟩
theorem rule_2d4b794c1475_15 (xs : List Entry) :
    review check_2d4b794c1475_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_15 x :=
  witness _ _
example : tests check_2d4b794c1475_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十七条（节选）　乡（镇）人民政府、街道办事处应当建立健全农村生活污水处理设施日常运行维护管理机制，保障设施正常运行。
乡镇和街道职责
-/
def check_2d4b794c1475_17 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立健全农村生活污水处理设施日常运行维护管理机制，保障设施正常运行", false⟩
theorem rule_2d4b794c1475_17 (xs : List Entry) :
    review check_2d4b794c1475_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_17 x :=
  witness _ _
example : tests check_2d4b794c1475_17 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第十八条（节选）　乡（镇）人民政府、街道办事处应当采取控源截污、垃圾清理、清淤疏浚、水系连通、生态修复、水体净化等措施治理农村黑臭水体，开展沟渠、坑塘等小微水体污水治理工作。
乡镇和街道职责
-/
def check_2d4b794c1475_18 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "采取控源截污、垃圾清理、清淤疏浚、水系连通、生态修复、水体净化等措施治理农村黑臭水体，开展沟渠、坑塘等小微水体污水治理工作", false⟩
theorem rule_2d4b794c1475_18 (xs : List Entry) :
    review check_2d4b794c1475_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_18 x :=
  witness _ _
example : tests check_2d4b794c1475_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十条（节选）　乡（镇）人民政府、街道办事处应当定期组织开展重点区域场所病媒生物集中消杀，清除老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生环境。
乡镇和街道职责
-/
def check_2d4b794c1475_40 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "定期组织开展重点区域场所病媒生物集中消杀，清除老鼠、苍蝇、蚊子、蟑螂等病媒生物及其孳生环境", false⟩
theorem rule_2d4b794c1475_40 (xs : List Entry) :
    review check_2d4b794c1475_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_40 x :=
  witness _ _
example : tests check_2d4b794c1475_40 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a32f3879a321d
原文节选
第四十二条（节选）　乡（镇）人民政府、街道办事处应当建立农村人居环境治理监督管理机制，完善日常巡查以及监督举报制度。
乡镇和街道职责
-/
def check_2d4b794c1475_42 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "建立农村人居环境治理监督管理机制，完善日常巡查以及监督举报制度", false⟩
theorem rule_2d4b794c1475_42 (xs : List Entry) :
    review check_2d4b794c1475_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2d4b794c1475_42 x :=
  witness _ _
example : tests check_2d4b794c1475_42 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市森林防火条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01634e4236fd43b6
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当制定森林火灾应急处置办法，报县（区）人民政府森林防火主管部门备案。
乡镇和街道职责
-/
def check_0fb1064fbee3_16 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "制定森林火灾应急处置办法，报县（区）人民政府森林防火主管部门备案", false⟩
theorem rule_0fb1064fbee3_16 (xs : List Entry) :
    review check_0fb1064fbee3_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fb1064fbee3_16 x :=
  witness _ _
example : tests check_0fb1064fbee3_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第八条（节选）　任何单位和个人不得损毁、涂改或者擅自移动保护标志和提示标识。
普遍禁止
-/
def check_aa6ea792ce09_8 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动保护标志和提示标识", true⟩
theorem rule_aa6ea792ce09_8 (xs : List Entry) :
    review check_aa6ea792ce09_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa6ea792ce09_8 x :=
  witness _ _
example : tests check_aa6ea792ce09_8 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01de956b43552
原文节选
第九条（节选）　任何单位和个人不得侵占、毁坏或者擅自移动泉域水资源监测设施设备及其标志。
普遍禁止
-/
def check_aa6ea792ce09_9 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、毁坏或者擅自移动泉域水资源监测设施设备及其标志", true⟩
theorem rule_aa6ea792ce09_9 (xs : List Entry) :
    review check_aa6ea792ce09_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aa6ea792ce09_9 x :=
  witness _ _
example : tests check_aa6ea792ce09_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内集中式饮用水水源地的保护管理工作。
乡镇和街道职责
-/
def check_db6e3f0fe175_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内集中式饮用水水源地的保护管理工作", false⟩
theorem rule_db6e3f0fe175_5 (xs : List Entry) :
    review check_db6e3f0fe175_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db6e3f0fe175_5 x :=
  witness _ _
example : tests check_db6e3f0fe175_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第十四条（节选）　任何单位和个人不得损毁、改变或者擅自移动保护区的地理界标、警示标志和隔离防护设施。
普遍禁止
-/
def check_db6e3f0fe175_14 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、改变或者擅自移动保护区的地理界标、警示标志和隔离防护设施", true⟩
theorem rule_db6e3f0fe175_14 (xs : List Entry) :
    review check_db6e3f0fe175_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db6e3f0fe175_14 x :=
  witness _ _
example : tests check_db6e3f0fe175_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《玉溪市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13417aaff0f8c
原文节选
第二十六条（节选）　乡（镇）人民政府、街道办事处应当组织和指导村（居）民委员会开展保护区、准保护区安全巡查，发现问题及时采取措施，并向上级人民政府和有关部门报告。
乡镇和街道职责
-/
def check_db6e3f0fe175_26 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织和指导村（居）民委员会开展保护区、准保护区安全巡查，发现问题及时采取措施，并向上级人民政府和有关部门报告", false⟩
theorem rule_db6e3f0fe175_26 (xs : List Entry) :
    review check_db6e3f0fe175_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_db6e3f0fe175_26 x :=
  witness _ _
example : tests check_db6e3f0fe175_26 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
