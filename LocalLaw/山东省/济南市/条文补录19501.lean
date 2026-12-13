import LocalLaw.Conditional
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《济南市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019648167112235e
原文节选
第四十四条（节选）　地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的，提请市人民代表大会会议审议。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_c6e29f0666d5_44 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" && !excepted && true then some "提请市人民代表大会会议审议" else none
theorem rule_c6e29f0666d5_44 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_c6e29f0666d5_44 s c e stage).isSome = true ↔
    s = true ∧ c "地方性法规案经常务委员会会议审议后，常务委员会认为有必要提请市人民代表大会审议的" = true ∧ e = false := by
  simp [check_c6e29f0666d5_44, and_assoc, apply_ite Option.isSome]
example : check_c6e29f0666d5_44 true (fun _ => true) false 0 = some "提请市人民代表大会会议审议" := rfl
example : check_c6e29f0666d5_44 true (fun _ => false) false 0 = none := rfl
example : check_c6e29f0666d5_44 true (fun _ => true) true 0 = none := rfl
example : check_c6e29f0666d5_44 false (fun _ => true) false 1 = none := rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第十一条（节选）　发生前款所列事故或者事件时，宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_4ffb1ac4cf33_11 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "发生前款所列事故或者事件时" && !excepted && (stage == 2) then some "宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门" else none
theorem rule_4ffb1ac4cf33_11 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_4ffb1ac4cf33_11 s c e stage).isSome = true ↔
    s = true ∧ c "发生前款所列事故或者事件时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_4ffb1ac4cf33_11, and_assoc, apply_ite Option.isSome]
example : check_4ffb1ac4cf33_11 true (fun _ => true) false 2 = some "宗教活动场所应当立即报告所在地的公安、应急管理、宗教事务等部门" := rfl
example : check_4ffb1ac4cf33_11 true (fun _ => false) false 2 = none := rfl
example : check_4ffb1ac4cf33_11 true (fun _ => true) true 2 = none := rfl
example : check_4ffb1ac4cf33_11 true (fun _ => true) false 0 = none := rfl

/- 《济南市山体保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af2d96de6
原文节选
第三十四条（节选）　有侵占、破坏山体等行为，或者负有山体保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的，检察机关、法律规定的社会组织依法提起公益诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f1add642c296_34 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有侵占、破坏山体等行为，或者负有山体保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的" && !excepted && true then some "检察机关、法律规定的社会组织依法提起公益诉讼" else none
theorem rule_f1add642c296_34 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f1add642c296_34 s c e stage).isSome = true ↔
    s = true ∧ c "有侵占、破坏山体等行为，或者负有山体保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的" = true ∧ e = false := by
  simp [check_f1add642c296_34, and_assoc, apply_ite Option.isSome]
example : check_f1add642c296_34 true (fun _ => true) false 0 = some "检察机关、法律规定的社会组织依法提起公益诉讼" := rfl
example : check_f1add642c296_34 true (fun _ => false) false 0 = none := rfl
example : check_f1add642c296_34 true (fun _ => true) true 0 = none := rfl
example : check_f1add642c296_34 false (fun _ => true) false 1 = none := rfl

/- 《济南市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb12472aa2
原文节选
第十二条（节选）　依法建立的乡镇、街道工会组织和其他基层工会组织具备法律规定的法人条件的，经市总工会审核登记，依法取得社会团体法人资格，其工会主席为法定代表人。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_8565113714bb_12 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "依法建立的乡镇、街道工会组织和其他基层工会组织具备法律规定的法人条件的" && !excepted && true then some "经市总工会审核登记，依法取得社会团体法人资格，其工会主席为法定代表人" else none
theorem rule_8565113714bb_12 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_8565113714bb_12 s c e stage).isSome = true ↔
    s = true ∧ c "依法建立的乡镇、街道工会组织和其他基层工会组织具备法律规定的法人条件的" = true ∧ e = false := by
  simp [check_8565113714bb_12, and_assoc, apply_ite Option.isSome]
example : check_8565113714bb_12 true (fun _ => true) false 0 = some "经市总工会审核登记，依法取得社会团体法人资格，其工会主席为法定代表人" := rfl
example : check_8565113714bb_12 true (fun _ => false) false 0 = none := rfl
example : check_8565113714bb_12 true (fun _ => true) true 0 = none := rfl
example : check_8565113714bb_12 false (fun _ => true) false 1 = none := rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第十八条（节选）　本条例第八条规定的专项规划编制实施前，市人民政府已经公布实施的《济南市户外广告和牌匾标识专项规划》，继续适用于该专项规划范围内户外广告和牌匾标识设置活动。
前件和对应事项之事前办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_3dd15d4afca7_18 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "本条例第八条规定的专项规划编制实施前" && !excepted && (stage == 1) then some "市人民政府已经公布实施的《济南市户外广告和牌匾标识专项规划》，继续适用于该专项规划范围内户外广告和牌匾标识设置活动" else none
theorem rule_3dd15d4afca7_18 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_3dd15d4afca7_18 s c e stage).isSome = true ↔
    s = true ∧ c "本条例第八条规定的专项规划编制实施前" = true ∧ e = false ∧ stage = 1 := by
  simp [check_3dd15d4afca7_18, and_assoc, apply_ite Option.isSome]
example : check_3dd15d4afca7_18 true (fun _ => true) false 1 = some "市人民政府已经公布实施的《济南市户外广告和牌匾标识专项规划》，继续适用于该专项规划范围内户外广告和牌匾标识设置活动" := rfl
example : check_3dd15d4afca7_18 true (fun _ => false) false 1 = none := rfl
example : check_3dd15d4afca7_18 true (fun _ => true) true 1 = none := rfl
example : check_3dd15d4afca7_18 true (fun _ => true) false 0 = none := rfl

/- 《济南市房屋登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f11ca230e2
原文节选
第七十四条（节选）　预告登记后，当事人在办理相应房屋登记时，应一并申请注销预告登记。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_94a182d77e32_74 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "预告登记后，当事人在办理相应房屋登记时" && !excepted && (stage == 2) then some "应一并申请注销预告登记" else none
theorem rule_94a182d77e32_74 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_94a182d77e32_74 s c e stage).isSome = true ↔
    s = true ∧ c "预告登记后，当事人在办理相应房屋登记时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_94a182d77e32_74, and_assoc, apply_ite Option.isSome]
example : check_94a182d77e32_74 true (fun _ => true) false 2 = some "应一并申请注销预告登记" := rfl
example : check_94a182d77e32_74 true (fun _ => false) false 2 = none := rfl
example : check_94a182d77e32_74 true (fun _ => true) true 2 = none := rfl
example : check_94a182d77e32_74 true (fun _ => true) false 0 = none := rfl

/- 《济南市文明养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625a936f082f
原文节选
第三十七条（节选）　不能查明养犬人身份信息的，按照无主犬只处理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d8558067ceb3_37 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "不能查明养犬人身份信息的" && !excepted && true then some "按照无主犬只处理" else none
theorem rule_d8558067ceb3_37 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d8558067ceb3_37 s c e stage).isSome = true ↔
    s = true ∧ c "不能查明养犬人身份信息的" = true ∧ e = false := by
  simp [check_d8558067ceb3_37, and_assoc, apply_ite Option.isSome]
example : check_d8558067ceb3_37 true (fun _ => true) false 0 = some "按照无主犬只处理" := rfl
example : check_d8558067ceb3_37 true (fun _ => false) false 0 = none := rfl
example : check_d8558067ceb3_37 true (fun _ => true) true 0 = none := rfl
example : check_d8558067ceb3_37 false (fun _ => true) false 1 = none := rfl

/- 《济南市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ffcf9ff4f7d
原文节选
第四十九条（节选）　公安机关交通管理部门应当按照景区景点周边客流、车流通行需求，合理规划交通路线，制定交通疏导方案，必要时可以实施单向通行等管控措施，优化交通信号配时，实行精准化交通疏导。
前件和对应事项之同时办理
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_ea6bed7598ef_49 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (stage : Nat) : Option String :=
  if scope && confirmed "公安机关交通管理部门应当按照景区景点周边客流、车流通行需求，合理规划交通路线，制定交通疏导方案，必要时可以实施单向通行等管控措施，优化交通信号配时" && !excepted && (stage == 2) then some "实行精准化交通疏导" else none
theorem rule_ea6bed7598ef_49 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_ea6bed7598ef_49 s c e stage).isSome = true ↔
    s = true ∧ c "公安机关交通管理部门应当按照景区景点周边客流、车流通行需求，合理规划交通路线，制定交通疏导方案，必要时可以实施单向通行等管控措施，优化交通信号配时" = true ∧ e = false ∧ stage = 2 := by
  simp [check_ea6bed7598ef_49, and_assoc, apply_ite Option.isSome]
example : check_ea6bed7598ef_49 true (fun _ => true) false 2 = some "实行精准化交通疏导" := rfl
example : check_ea6bed7598ef_49 true (fun _ => false) false 2 = none := rfl
example : check_ea6bed7598ef_49 true (fun _ => true) true 2 = none := rfl
example : check_ea6bed7598ef_49 true (fun _ => true) false 0 = none := rfl

/- 《济南市村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea5a6129d4
原文节选
第四十一条（节选）　行政村建立了统一的集体经济组织的，村集体财务由其负责管理。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d3bbc6e4d1fc_41 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "行政村建立了统一的集体经济组织的" && !excepted && true then some "村集体财务由其负责管理" else none
theorem rule_d3bbc6e4d1fc_41 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d3bbc6e4d1fc_41 s c e stage).isSome = true ↔
    s = true ∧ c "行政村建立了统一的集体经济组织的" = true ∧ e = false := by
  simp [check_d3bbc6e4d1fc_41, and_assoc, apply_ite Option.isSome]
example : check_d3bbc6e4d1fc_41 true (fun _ => true) false 0 = some "村集体财务由其负责管理" := rfl
example : check_d3bbc6e4d1fc_41 true (fun _ => false) false 0 = none := rfl
example : check_d3bbc6e4d1fc_41 true (fun _ => true) true 0 = none := rfl
example : check_d3bbc6e4d1fc_41 false (fun _ => true) false 1 = none := rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十四条（节选）　县、区国土资源主管部门对违反本规定的行为应当给予行政处罚而未给予行政处罚的,市国土资源主管部门有权责令改正或者直接给予行政处罚。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_beff04350110_24 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "县、区国土资源主管部门对违反本规定的行为应当给予行政处罚而未给予行政处罚的" && !excepted && true then some "市国土资源主管部门有权责令改正或者直接给予行政处罚" else none
theorem rule_beff04350110_24 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_beff04350110_24 s c e stage).isSome = true ↔
    s = true ∧ c "县、区国土资源主管部门对违反本规定的行为应当给予行政处罚而未给予行政处罚的" = true ∧ e = false := by
  simp [check_beff04350110_24, and_assoc, apply_ite Option.isSome]
example : check_beff04350110_24 true (fun _ => true) false 0 = some "市国土资源主管部门有权责令改正或者直接给予行政处罚" := rfl
example : check_beff04350110_24 true (fun _ => false) false 0 = none := rfl
example : check_beff04350110_24 true (fun _ => true) true 0 = none := rfl
example : check_beff04350110_24 false (fun _ => true) false 1 = none := rfl

/- 《济南市矿产资源管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0e145e8153c
原文节选
第二十七条（节选）　国土资源主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊的,按照法律、法规有关规定,由其所在单位或者上级主管机关给予行政处分;
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_beff04350110_27 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "国土资源主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊的" && !excepted && true then some "按照法律、法规有关规定,由其所在单位或者上级主管机关给予行政处分" else none
theorem rule_beff04350110_27 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_beff04350110_27 s c e stage).isSome = true ↔
    s = true ∧ c "国土资源主管部门及其工作人员滥用职权、玩忽职守、徇私舞弊的" = true ∧ e = false := by
  simp [check_beff04350110_27, and_assoc, apply_ite Option.isSome]
example : check_beff04350110_27 true (fun _ => true) false 0 = some "按照法律、法规有关规定,由其所在单位或者上级主管机关给予行政处分" := rfl
example : check_beff04350110_27 true (fun _ => false) false 0 = none := rfl
example : check_beff04350110_27 true (fun _ => true) true 0 = none := rfl
example : check_beff04350110_27 false (fun _ => true) false 1 = none := rfl

/- 《济南市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a3f2d5f242b
原文节选
第五十二条（节选）　有侵占林地、绿地等破坏绿化行为，或者负有绿化保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的，检察机关、法律规定的社会组织依法提起公益诉讼。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_d875caf8823f_52 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "有侵占林地、绿地等破坏绿化行为，或者负有绿化保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的" && !excepted && true then some "检察机关、法律规定的社会组织依法提起公益诉讼" else none
theorem rule_d875caf8823f_52 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_d875caf8823f_52 s c e stage).isSome = true ↔
    s = true ∧ c "有侵占林地、绿地等破坏绿化行为，或者负有绿化保护管理职责的部门及其工作人员违法行使职权或者不作为，致使社会公共利益受到侵害的" = true ∧ e = false := by
  simp [check_d875caf8823f_52, and_assoc, apply_ite Option.isSome]
example : check_d875caf8823f_52 true (fun _ => true) false 0 = some "检察机关、法律规定的社会组织依法提起公益诉讼" := rfl
example : check_d875caf8823f_52 true (fun _ => false) false 0 = none := rfl
example : check_d875caf8823f_52 true (fun _ => true) true 0 = none := rfl
example : check_d875caf8823f_52 false (fun _ => true) false 1 = none := rfl

/- 《济南高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e6a922ee
原文节选
第二十八条（节选）　留学人员在国外取得专业执业资格，其所在国政府与我国政府有互认协议的，在高新区享有相应执业资格。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_83f3af86cb9d_28 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "留学人员在国外取得专业执业资格，其所在国政府与我国政府有互认协议的" && !excepted && true then some "在高新区享有相应执业资格" else none
theorem rule_83f3af86cb9d_28 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_83f3af86cb9d_28 s c e stage).isSome = true ↔
    s = true ∧ c "留学人员在国外取得专业执业资格，其所在国政府与我国政府有互认协议的" = true ∧ e = false := by
  simp [check_83f3af86cb9d_28, and_assoc, apply_ite Option.isSome]
example : check_83f3af86cb9d_28 true (fun _ => true) false 0 = some "在高新区享有相应执业资格" := rfl
example : check_83f3af86cb9d_28 true (fun _ => false) false 0 = none := rfl
example : check_83f3af86cb9d_28 true (fun _ => true) true 0 = none := rfl
example : check_83f3af86cb9d_28 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement
