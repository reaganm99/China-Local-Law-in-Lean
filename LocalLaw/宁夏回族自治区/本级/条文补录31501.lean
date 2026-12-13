import Std

/- 核对本款明确写出的事项和办理阶段。按原文事项名称、文种或制度类别及动作查验同一事项的记录。
   两个阶段均有明文时要求两项分别落实，不以已制定推断已实施。健全、完善等效果依外部结论。
   这里只核对该动作是否有肯定证据。条款适用、主体、规范强度、所涉文件内容及其他要求须独立核实。
   不把未核完等同未履行，也不把倡导事项改成强制义务。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016652c82be502a8
原文节选
第十七条（节选）　建立研究开发平台
制度或文件的指定形成与实施阶段
-/
def instrument_5b27dbb86639_17 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "研究开发" "平台" "建立" = some true)
theorem rule_5b27dbb86639_17 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_5b27dbb86639_17 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "研究开发" "平台" "建立" = some true := by
  simp [instrument_5b27dbb86639_17]
example : instrument_5b27dbb86639_17 true (fun n k _ => some (n == "研究开发" && k == "平台")) = true := by decide
example : instrument_5b27dbb86639_17 true (fun _ _ _ => none) = false := by decide
example : instrument_5b27dbb86639_17 true (fun _ _ _ => some false) = false := by decide
example : instrument_5b27dbb86639_17 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a0a3110d7ca3
原文节选
第十二条（节选）　建立安全生产工作协作机制
制度或文件的指定形成与实施阶段
-/
def instrument_8f7023be3ad0_12 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "安全生产工作协作" "机制" "建立" = some true)
theorem rule_8f7023be3ad0_12 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_8f7023be3ad0_12 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "安全生产工作协作" "机制" "建立" = some true := by
  simp [instrument_8f7023be3ad0_12]
example : instrument_8f7023be3ad0_12 true (fun n k _ => some (n == "安全生产工作协作" && k == "机制")) = true := by decide
example : instrument_8f7023be3ad0_12 true (fun _ _ _ => none) = false := by decide
example : instrument_8f7023be3ad0_12 true (fun _ _ _ => some false) = false := by decide
example : instrument_8f7023be3ad0_12 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区家庭服务业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca796f0b00
原文节选
第二十一条（节选）　执行员工制家庭服务企业的劳动管理规定
制度或文件的指定形成与实施阶段
-/
def instrument_0a83b2fe9373_21 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "员工制家庭服务企业的劳动管理" "规定" "执行" = some true)
theorem rule_0a83b2fe9373_21 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_0a83b2fe9373_21 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "员工制家庭服务企业的劳动管理" "规定" "执行" = some true := by
  simp [instrument_0a83b2fe9373_21]
example : instrument_0a83b2fe9373_21 true (fun n k _ => some (n == "员工制家庭服务企业的劳动管理" && k == "规定")) = true := by decide
example : instrument_0a83b2fe9373_21 true (fun _ _ _ => none) = false := by decide
example : instrument_0a83b2fe9373_21 true (fun _ _ _ => some false) = false := by decide
example : instrument_0a83b2fe9373_21 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区建设黄河流域生态保护和高质量发展先行区促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f0c5bba017f1f6a28be73ca
原文节选
第五十六条（节选）　建立开放平台
制度或文件的指定形成与实施阶段
-/
def instrument_14ccc0c73646_56 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "开放" "平台" "建立" = some true)
theorem rule_14ccc0c73646_56 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_14ccc0c73646_56 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "开放" "平台" "建立" = some true := by
  simp [instrument_14ccc0c73646_56]
example : instrument_14ccc0c73646_56 true (fun n k _ => some (n == "开放" && k == "平台")) = true := by decide
example : instrument_14ccc0c73646_56 true (fun _ _ _ => none) = false := by decide
example : instrument_14ccc0c73646_56 true (fun _ _ _ => some false) = false := by decide
example : instrument_14ccc0c73646_56 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区枸杞产业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181a489f3633493
原文节选
第四十一条（节选）　建立健全地理标志证明商标使用制度
制度或文件的并列阶段要求
-/
def instrument_acb9fa39af93_41 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "地理标志证明商标使用" "制度" "建立" = some true ∧ evidence "地理标志证明商标使用" "制度" "健全" = some true)
theorem rule_acb9fa39af93_41 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_acb9fa39af93_41 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "地理标志证明商标使用" "制度" "建立" = some true ∧ evidence "地理标志证明商标使用" "制度" "健全" = some true := by
  simp [instrument_acb9fa39af93_41]
example : instrument_acb9fa39af93_41 true (fun n k _ => some (n == "地理标志证明商标使用" && k == "制度")) = true := by decide
example : instrument_acb9fa39af93_41 true (fun _ _ _ => none) = false := by decide
example : instrument_acb9fa39af93_41 true (fun _ _ _ => some false) = false := by decide
example : instrument_acb9fa39af93_41 false (fun _ _ _ => some true) = false := by decide
example : instrument_acb9fa39af93_41 true (fun _ _ s => some (s == "建立")) = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第四条（节选）　实行许可证制度
制度或文件的指定形成与实施阶段
-/
def instrument_26f009961dfc_4 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "许可证" "制度" "实行" = some true)
theorem rule_26f009961dfc_4 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_26f009961dfc_4 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "许可证" "制度" "实行" = some true := by
  simp [instrument_26f009961dfc_4]
example : instrument_26f009961dfc_4 true (fun n k _ => some (n == "许可证" && k == "制度")) = true := by decide
example : instrument_26f009961dfc_4 true (fun _ _ _ => none) = false := by decide
example : instrument_26f009961dfc_4 true (fun _ _ _ => some false) = false := by decide
example : instrument_26f009961dfc_4 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区畜禽屠宰管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820d548627c
原文节选
第三十一条（节选）　建立畜禽定点屠宰工作协调制度
制度或文件的指定形成与实施阶段
-/
def instrument_1c587638c036_31 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "畜禽定点屠宰工作协调" "制度" "建立" = some true)
theorem rule_1c587638c036_31 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_1c587638c036_31 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "畜禽定点屠宰工作协调" "制度" "建立" = some true := by
  simp [instrument_1c587638c036_31]
example : instrument_1c587638c036_31 true (fun n k _ => some (n == "畜禽定点屠宰工作协调" && k == "制度")) = true := by decide
example : instrument_1c587638c036_31 true (fun _ _ _ => none) = false := by decide
example : instrument_1c587638c036_31 true (fun _ _ _ => some false) = false := by decide
example : instrument_1c587638c036_31 false (fun _ _ _ => some true) = false := by decide

/- 《宁夏回族自治区道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91474853daf
原文节选
第二十四条（节选）　实行道路交通安全违法行为累积记分制度
制度或文件的指定形成与实施阶段
-/
def instrument_50e39f718b2e_24 (sameMatter : Bool)
    (evidence : String → String → String → Option Bool) : Bool :=
  decide (sameMatter = true ∧ evidence "道路交通安全违法行为累积记分" "制度" "实行" = some true)
theorem rule_50e39f718b2e_24 (sameMatter : Bool) (evidence : String → String → String → Option Bool) :
    instrument_50e39f718b2e_24 sameMatter evidence = true ↔ sameMatter = true ∧ evidence "道路交通安全违法行为累积记分" "制度" "实行" = some true := by
  simp [instrument_50e39f718b2e_24]
example : instrument_50e39f718b2e_24 true (fun n k _ => some (n == "道路交通安全违法行为累积记分" && k == "制度")) = true := by decide
example : instrument_50e39f718b2e_24 true (fun _ _ _ => none) = false := by decide
example : instrument_50e39f718b2e_24 true (fun _ _ _ => some false) = false := by decide
example : instrument_50e39f718b2e_24 false (fun _ _ _ => some true) = false := by decide

end LocalLaw.Supplement
