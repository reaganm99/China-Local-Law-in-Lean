import LocalLaw.ScopedActs

/- 识别节选中明示的保护、监督、领导或限制排除关系。必须另核同一主体和事项、完整法定前提与例外。
仅排除指定限制时，其他资格、审批条件和法律后果仍按原文判断。发言表决限明确规定的会议和职务范围。
“受保护”不能据此认定已经侵权，“受监督”也不等于已实际履行监督。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第三十五条（节选）　在不影响过往车辆通行的前提下，养护作业车辆行驶方向、路线不受交通标志、标线限制，过往车辆应当避让。
明示条件下不受特定限制
-/
inductive ExpressRelation_7a7bb120f123_35 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_7a7bb120f123_35 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_7a7bb120f123_35 × String) :=
  if sameMatter && applies "在不影响过往车辆通行的前提下，养护作业车辆行驶方向、路线" && !hasException then some (.restrictionLifted, "交通标志、标线限制") else none
theorem rule_7a7bb120f123_35 (s : String → Bool) (linked excepted : Bool) :
    check_7a7bb120f123_35 s linked excepted = some (.restrictionLifted, "交通标志、标线限制") ↔
    linked = true ∧ s "在不影响过往车辆通行的前提下，养护作业车辆行驶方向、路线" = true ∧ excepted = false := by
  simp [check_7a7bb120f123_35, and_assoc]
example : check_7a7bb120f123_35 (fun _ => true) true false = some (.restrictionLifted, "交通标志、标线限制") := rfl
example : check_7a7bb120f123_35 (fun _ => true) true true = none := rfl
example : check_7a7bb120f123_35 (fun _ => false) true false = none := rfl
example : check_7a7bb120f123_35 (fun _ => true) false false = none := rfl

/- 《吉林省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6b5023d0b4b
原文节选
第四十八条（节选）　不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表，受原选区选民的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_b609e7393bec_48 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_b609e7393bec_48 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_b609e7393bec_48 × String) :=
  if sameMatter && applies "不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表，" && !hasException then some (.oversight, "原选区选民的监督") else none
theorem rule_b609e7393bec_48 (s : String → Bool) (linked excepted : Bool) :
    check_b609e7393bec_48 s linked excepted = some (.oversight, "原选区选民的监督") ↔
    linked = true ∧ s "不设区的市、市辖区、县、自治县、乡、民族乡、镇人民代表大会代表，" = true ∧ excepted = false := by
  simp [check_b609e7393bec_48, and_assoc]
example : check_b609e7393bec_48 (fun _ => true) true false = some (.oversight, "原选区选民的监督") := rfl
example : check_b609e7393bec_48 (fun _ => true) true true = none := rfl
example : check_b609e7393bec_48 (fun _ => false) true false = none := rfl
example : check_b609e7393bec_48 (fun _ => true) false false = none := rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十七条（节选）　代表在本级人民代表大会期间的各种会议、常务委员会会议、专门委员会会议及其组织的各种会议上的发言和表决，参加闭会期间统一组织的各种执行代表职务活动中的发言，不受法律追究。
特定发言或表决不受追究
-/
inductive ExpressRelation_1ff4c66268bc_37 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_1ff4c66268bc_37 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_1ff4c66268bc_37 × String) :=
  if sameMatter && applies "代表在本级人民代表大会期间的各种会议、常务委员会会议、专门委员会会议及其组织的各种会议上的发言和表决，参加闭会期间统一组织的各种执行代表职务活动中的发言，" && !hasException then some (.noLiabilityForSpeech, "法律追究") else none
theorem rule_1ff4c66268bc_37 (s : String → Bool) (linked excepted : Bool) :
    check_1ff4c66268bc_37 s linked excepted = some (.noLiabilityForSpeech, "法律追究") ↔
    linked = true ∧ s "代表在本级人民代表大会期间的各种会议、常务委员会会议、专门委员会会议及其组织的各种会议上的发言和表决，参加闭会期间统一组织的各种执行代表职务活动中的发言，" = true ∧ excepted = false := by
  simp [check_1ff4c66268bc_37, and_assoc]
example : check_1ff4c66268bc_37 (fun _ => true) true false = some (.noLiabilityForSpeech, "法律追究") := rfl
example : check_1ff4c66268bc_37 (fun _ => true) true true = none := rfl
example : check_1ff4c66268bc_37 (fun _ => false) true false = none := rfl
example : check_1ff4c66268bc_37 (fun _ => true) false false = none := rfl

/- 《吉林省校园、校舍保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128586ee717c1
原文节选
第二条（节选）　各级各类学校，不论所有制性质和隶属关系如何，其校园、校舍、运动场、校办工厂、农场等及其它一切设备和财产均受法律保护，不允许任何单位或个人侵占或变相侵占。
受保护事项及适用前提
-/
inductive ExpressRelation_de1b0fa35d92_2 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_de1b0fa35d92_2 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_de1b0fa35d92_2 × String) :=
  if sameMatter && applies "各级各类学校，不论所有制性质和隶属关系如何，其校园、校舍、运动场、校办工厂、农场等及其它一切设备和财产均" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_de1b0fa35d92_2 (s : String → Bool) (linked excepted : Bool) :
    check_de1b0fa35d92_2 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "各级各类学校，不论所有制性质和隶属关系如何，其校园、校舍、运动场、校办工厂、农场等及其它一切设备和财产均" = true ∧ excepted = false := by
  simp [check_de1b0fa35d92_2, and_assoc]
example : check_de1b0fa35d92_2 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_de1b0fa35d92_2 (fun _ => true) true true = none := rfl
example : check_de1b0fa35d92_2 (fun _ => false) true false = none := rfl
example : check_de1b0fa35d92_2 (fun _ => true) false false = none := rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第三十七条（节选）　红十字会财产的收入和使用情况，依法接受人民政府审计等部门的监督。
监督主体与受监督对象
-/
inductive ExpressRelation_bdbe34b4f9a2_37 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_bdbe34b4f9a2_37 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_bdbe34b4f9a2_37 × String) :=
  if sameMatter && applies "红十字会财产的收入和使用情况，依法" && !hasException then some (.oversight, "人民政府审计等部门的监督") else none
theorem rule_bdbe34b4f9a2_37 (s : String → Bool) (linked excepted : Bool) :
    check_bdbe34b4f9a2_37 s linked excepted = some (.oversight, "人民政府审计等部门的监督") ↔
    linked = true ∧ s "红十字会财产的收入和使用情况，依法" = true ∧ excepted = false := by
  simp [check_bdbe34b4f9a2_37, and_assoc]
example : check_bdbe34b4f9a2_37 (fun _ => true) true false = some (.oversight, "人民政府审计等部门的监督") := rfl
example : check_bdbe34b4f9a2_37 (fun _ => true) true true = none := rfl
example : check_bdbe34b4f9a2_37 (fun _ => false) true false = none := rfl
example : check_bdbe34b4f9a2_37 (fun _ => true) false false = none := rfl

/- 《吉林省通信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2be114a53dd6
原文节选
第三条（节选）　通信设施是支撑经济社会数字化、网络化、智能化发展的战略性、基础性、先导性公共基础设施，受法律保护。
受保护事项及适用前提
-/
inductive ExpressRelation_f9868d94c22d_3 where
  | protectedMatter | oversight | leadership | restrictionLifted | noLiabilityForSpeech
  deriving DecidableEq
def check_f9868d94c22d_3 (applies : String → Bool) (sameMatter hasException : Bool) :
    Option (ExpressRelation_f9868d94c22d_3 × String) :=
  if sameMatter && applies "通信设施是支撑经济社会数字化、网络化、智能化发展的战略性、基础性、先导性公共基础设施，" && !hasException then some (.protectedMatter, "法律保护") else none
theorem rule_f9868d94c22d_3 (s : String → Bool) (linked excepted : Bool) :
    check_f9868d94c22d_3 s linked excepted = some (.protectedMatter, "法律保护") ↔
    linked = true ∧ s "通信设施是支撑经济社会数字化、网络化、智能化发展的战略性、基础性、先导性公共基础设施，" = true ∧ excepted = false := by
  simp [check_f9868d94c22d_3, and_assoc]
example : check_f9868d94c22d_3 (fun _ => true) true false = some (.protectedMatter, "法律保护") := rfl
example : check_f9868d94c22d_3 (fun _ => true) true true = none := rfl
example : check_f9868d94c22d_3 (fun _ => false) true false = none := rfl
example : check_f9868d94c22d_3 (fun _ => true) false false = none := rfl

end LocalLaw.Supplement
