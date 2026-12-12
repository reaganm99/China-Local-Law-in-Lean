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

/- 《河源市农业气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a77286d002370
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责组织开展本辖区农业气候资源保护和开发利用的各项工作，配合有关主管部门做好农业气候资源保护和农产品气候品质评价、品牌推广应用等相关工作。
乡镇和街道职责
-/
def check_efb98bcf45d6_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责组织开展本辖区农业气候资源保护和开发利用的各项工作，配合有关主管部门做好农业气候资源保护和农产品气候品质评价、品牌推广应用等相关工作", false⟩
theorem rule_efb98bcf45d6_4 (xs : List Entry) :
    review check_efb98bcf45d6_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_efb98bcf45d6_4 x :=
  witness _ _
example : tests check_efb98bcf45d6_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105befa43574
原文节选
第二十七条（节选）　任何单位和个人不得阻止或者妨害垃圾收集、运输、处理设施的建设及正常运行。
普遍禁止
-/
def check_c1ef0ed3419a_27 : Rule := ⟨.publicActors, "任何单位和个人", "阻止或者妨害垃圾收集、运输、处理设施的建设及正常运行", true⟩
theorem rule_c1ef0ed3419a_27 (xs : List Entry) :
    review check_c1ef0ed3419a_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c1ef0ed3419a_27 x :=
  witness _ _
example : tests check_c1ef0ed3419a_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市恐龙地质遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cdc1eb84d5d
原文节选
第二十三条（节选）　任何单位和个人不得擅自移动或者破坏自然保护区的界标。
普遍禁止
-/
def check_ba3344b437b2_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动或者破坏自然保护区的界标", true⟩
theorem rule_ba3344b437b2_23 (xs : List Entry) :
    review check_ba3344b437b2_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ba3344b437b2_23 x :=
  witness _ _
example : tests check_ba3344b437b2_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a210679fd9369b
原文节选
第四条（节选）　村民委员会、居民委员会应当协助市、县（区）有关部门和乡镇人民政府、街道办事处开展扬尘污染防治工作。
村居委员会职责
-/
def check_e5f345f5d0d8_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助市、县（区）有关部门和乡镇人民政府、街道办事处开展扬尘污染防治工作", false⟩
theorem rule_e5f345f5d0d8_4 (xs : List Entry) :
    review check_e5f345f5d0d8_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e5f345f5d0d8_4 x :=
  witness _ _
example : tests check_e5f345f5d0d8_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2105ef73535bd
原文节选
第四条（节选）　村民委员会、居民委员会应当推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作。
村居委员会职责
-/
def check_d4e6b0b673cf_4 : Rule := ⟨.committees, "村民委员会、居民委员会", "推动将文明行为基本要求纳入村规民约、居民公约，协助做好文明行为促进工作", false⟩
theorem rule_d4e6b0b673cf_4 (xs : List Entry) :
    review check_d4e6b0b673cf_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d4e6b0b673cf_4 x :=
  witness _ _
example : tests check_d4e6b0b673cf_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当以村民委员会、居民委员会为单元，划分责任网格区，明确并公布暴雨灾害预警转移责任人。
乡镇和街道职责
-/
def check_6d983bd94006_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "以村民委员会、居民委员会为单元，划分责任网格区，明确并公布暴雨灾害预警转移责任人", false⟩
theorem rule_6d983bd94006_6 (xs : List Entry) :
    review check_6d983bd94006_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d983bd94006_6 x :=
  witness _ _
example : tests check_6d983bd94006_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十条（节选）　任何组织和个人不得向公众传播非气象主管机构所属气象台站提供的暴雨灾害预警信号。
普遍禁止
-/
def check_6d983bd94006_10 : Rule := ⟨.publicActors, "任何组织和个人", "向公众传播非气象主管机构所属气象台站提供的暴雨灾害预警信号", true⟩
theorem rule_6d983bd94006_10 (xs : List Entry) :
    review check_6d983bd94006_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d983bd94006_10 x :=
  witness _ _
example : tests check_6d983bd94006_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十四条（节选）　村民委员会、居民委员会应当利用广播、高音喇叭、鸣锣吹哨等多种方式，及时传递预警信息。
村居委员会职责
-/
def check_6d983bd94006_14 : Rule := ⟨.committees, "村民委员会、居民委员会", "利用广播、高音喇叭、鸣锣吹哨等多种方式，及时传递预警信息", false⟩
theorem rule_6d983bd94006_14 (xs : List Entry) :
    review check_6d983bd94006_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d983bd94006_14 x :=
  witness _ _
example : tests check_6d983bd94006_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第十八条（节选）　村民委员会、居民委员会应当按照人民政府决定、命令和应急预案，根据现场情况及时确定转移路线，配合组织转移危险区域人员。
村居委员会职责
-/
def check_6d983bd94006_18 : Rule := ⟨.committees, "村民委员会、居民委员会", "按照人民政府决定、命令和应急预案，根据现场情况及时确定转移路线，配合组织转移危险区域人员", false⟩
theorem rule_6d983bd94006_18 (xs : List Entry) :
    review check_6d983bd94006_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d983bd94006_18 x :=
  witness _ _
example : tests check_6d983bd94006_18 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701845b61fce04da3
原文节选
第二十七条（节选）　乡镇人民政府、街道办事处应当在每年三月底前指导村民委员会、居民委员会完成对辖区范围内暴雨灾害隐患排查及有关设施的加固、风险警示等工作。
乡镇和街道职责
-/
def check_6d983bd94006_27 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在每年三月底前指导村民委员会、居民委员会完成对辖区范围内暴雨灾害隐患排查及有关设施的加固、风险警示等工作", false⟩
theorem rule_6d983bd94006_27 (xs : List Entry) :
    review check_6d983bd94006_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6d983bd94006_27 x :=
  witness _ _
example : tests check_6d983bd94006_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《河源市电网建设和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21057543005e7
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内电网建设和供电服务工作。
乡镇和街道职责
-/
def check_b7c49c099cb0_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内电网建设和供电服务工作", false⟩
theorem rule_b7c49c099cb0_3 (xs : List Entry) :
    review check_b7c49c099cb0_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b7c49c099cb0_3 x :=
  witness _ _
example : tests check_b7c49c099cb0_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
