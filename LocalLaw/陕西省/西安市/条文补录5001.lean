import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《西安市不可移动文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863a953300f65
原文节选
第二条（节选）　本市行政区域内的不可移动文物保护工作及其相关活动适用本条例。
地域与主事项核对
-/
def check_01dfc3440344_2 : Rule := ⟨"本市行政区域内", "的不可移动文物保护工作及其相关活动", none⟩
theorem rule_01dfc3440344_2 (e : Evidence) :
    matched (review check_01dfc3440344_2 e) ↔ (e check_01dfc3440344_2).withinArea "本市行政区域内" = .yes ∧
      (e check_01dfc3440344_2).excluded = .no ∧
      ((e check_01dfc3440344_2).primary "的不可移动文物保护工作及其相关活动" = .yes ∨ extensionFact check_01dfc3440344_2 (e check_01dfc3440344_2) = .yes) :=
  review_iff check_01dfc3440344_2 e
example : tests check_01dfc3440344_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178690326591c46
原文节选
第二条（节选）　本市行政区域内的企业民主管理活动适用本条例。
地域与主事项核对
-/
def check_fbb1087d55a0_2 : Rule := ⟨"本市行政区域内", "的企业民主管理活动", none⟩
theorem rule_fbb1087d55a0_2 (e : Evidence) :
    matched (review check_fbb1087d55a0_2 e) ↔ (e check_fbb1087d55a0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_fbb1087d55a0_2).excluded = .no ∧
      ((e check_fbb1087d55a0_2).primary "的企业民主管理活动" = .yes ∨ extensionFact check_fbb1087d55a0_2 (e check_fbb1087d55a0_2) = .yes) :=
  review_iff check_fbb1087d55a0_2 e
example : tests check_fbb1087d55a0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e54c1a5b37c7a
原文节选
第三条（节选）　本市行政区域内会展业的促进、服务和规范适用本条例。
地域与主事项核对
-/
def check_e3e6db7db8c6_3 : Rule := ⟨"本市行政区域内", "会展业的促进、服务和规范", none⟩
theorem rule_e3e6db7db8c6_3 (e : Evidence) :
    matched (review check_e3e6db7db8c6_3 e) ↔ (e check_e3e6db7db8c6_3).withinArea "本市行政区域内" = .yes ∧
      (e check_e3e6db7db8c6_3).excluded = .no ∧
      ((e check_e3e6db7db8c6_3).primary "会展业的促进、服务和规范" = .yes ∨ extensionFact check_e3e6db7db8c6_3 (e check_e3e6db7db8c6_3) = .yes) :=
  review_iff check_e3e6db7db8c6_3 e
example : tests check_e3e6db7db8c6_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第三条（节选）　本市行政区域内古树名木的保护适用本条例。
地域与主事项核对
-/
def check_61d81efdf0f2_3 : Rule := ⟨"本市行政区域内", "古树名木的保护", none⟩
theorem rule_61d81efdf0f2_3 (e : Evidence) :
    matched (review check_61d81efdf0f2_3 e) ↔ (e check_61d81efdf0f2_3).withinArea "本市行政区域内" = .yes ∧
      (e check_61d81efdf0f2_3).excluded = .no ∧
      ((e check_61d81efdf0f2_3).primary "古树名木的保护" = .yes ∨ extensionFact check_61d81efdf0f2_3 (e check_61d81efdf0f2_3) = .yes) :=
  review_iff check_61d81efdf0f2_3 e
example : tests check_61d81efdf0f2_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市土地储备条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ffa47d2eb1a7e
原文节选
第二条（节选）　本市行政区域内的土地储备适用本条例。
地域与主事项核对
-/
def check_24c136789d16_2 : Rule := ⟨"本市行政区域内", "的土地储备", none⟩
theorem rule_24c136789d16_2 (e : Evidence) :
    matched (review check_24c136789d16_2 e) ↔ (e check_24c136789d16_2).withinArea "本市行政区域内" = .yes ∧
      (e check_24c136789d16_2).excluded = .no ∧
      ((e check_24c136789d16_2).primary "的土地储备" = .yes ∨ extensionFact check_24c136789d16_2 (e check_24c136789d16_2) = .yes) :=
  review_iff check_24c136789d16_2 e
example : tests check_24c136789d16_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191970647f51a03
原文节选
第二条（节选）　本市行政区域内城市供水用水和相关活动适用本条例。
地域与主事项核对
-/
def check_ae05c865e4a8_2 : Rule := ⟨"本市行政区域内", "城市供水用水和相关活动", none⟩
theorem rule_ae05c865e4a8_2 (e : Evidence) :
    matched (review check_ae05c865e4a8_2 e) ↔ (e check_ae05c865e4a8_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ae05c865e4a8_2).excluded = .no ∧
      ((e check_ae05c865e4a8_2).primary "城市供水用水和相关活动" = .yes ∨ extensionFact check_ae05c865e4a8_2 (e check_ae05c865e4a8_2) = .yes) :=
  review_iff check_ae05c865e4a8_2 e
example : tests check_ae05c865e4a8_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市城市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863adb4030f9c
原文节选
第二条（节选）　本市行政区域内国有土地上合法建造经竣工验收合格后投入使用的房屋安全管理适用本条例。
地域与主事项核对
-/
def check_6308d9e71cf0_2 : Rule := ⟨"本市行政区域内", "国有土地上合法建造经竣工验收合格后投入使用的房屋安全管理", none⟩
theorem rule_6308d9e71cf0_2 (e : Evidence) :
    matched (review check_6308d9e71cf0_2 e) ↔ (e check_6308d9e71cf0_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6308d9e71cf0_2).excluded = .no ∧
      ((e check_6308d9e71cf0_2).primary "国有土地上合法建造经竣工验收合格后投入使用的房屋安全管理" = .yes ∨ extensionFact check_6308d9e71cf0_2 (e check_6308d9e71cf0_2) = .yes) :=
  review_iff check_6308d9e71cf0_2 e
example : tests check_6308d9e71cf0_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二条（节选）　本条例适用于本市行政区域内城市饮用水源的污染防治管理。
地域与主事项核对
-/
def check_db0e6432d667_2 : Rule := ⟨"本市行政区域内", "城市饮用水源的污染防治管理", none⟩
theorem rule_db0e6432d667_2 (e : Evidence) :
    matched (review check_db0e6432d667_2 e) ↔ (e check_db0e6432d667_2).withinArea "本市行政区域内" = .yes ∧
      (e check_db0e6432d667_2).excluded = .no ∧
      ((e check_db0e6432d667_2).primary "城市饮用水源的污染防治管理" = .yes ∨ extensionFact check_db0e6432d667_2 (e check_db0e6432d667_2) = .yes) :=
  review_iff check_db0e6432d667_2 e
example : tests check_db0e6432d667_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ef72b0118b
原文节选
第二条（节选）　本条例适用于本市行政区域内的大气污染防治及其监督管理活动。
地域和管理活动扩展核对
-/
def check_cb6296618fdc_2 : Rule := ⟨"本市行政区域内", "的大气污染防治", (some "及其监督管理活动")⟩
theorem rule_cb6296618fdc_2 (e : Evidence) :
    matched (review check_cb6296618fdc_2 e) ↔ (e check_cb6296618fdc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_cb6296618fdc_2).excluded = .no ∧
      ((e check_cb6296618fdc_2).primary "的大气污染防治" = .yes ∨ extensionFact check_cb6296618fdc_2 (e check_cb6296618fdc_2) = .yes) :=
  review_iff check_cb6296618fdc_2 e
example : tests check_cb6296618fdc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市工业节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb92018359fee54f40f6
原文节选
第二条（节选）　本市行政区域内工业节能及监督管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_a705fd01a9b7_2 : Rule := ⟨"本市行政区域内", "工业节能", (some "及监督管理活动")⟩
theorem rule_a705fd01a9b7_2 (e : Evidence) :
    matched (review check_a705fd01a9b7_2 e) ↔ (e check_a705fd01a9b7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_a705fd01a9b7_2).excluded = .no ∧
      ((e check_a705fd01a9b7_2).primary "工业节能" = .yes ∨ extensionFact check_a705fd01a9b7_2 (e check_a705fd01a9b7_2) = .yes) :=
  review_iff check_a705fd01a9b7_2 e
example : tests check_a705fd01a9b7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f1fe41c9d
原文节选
第三条（节选）　本条例适用于本市行政区域内户外广告设置及其相关管理活动。
地域和管理活动扩展核对
-/
def check_99a294d7202d_3 : Rule := ⟨"本市行政区域内", "户外广告设置", (some "及其相关管理活动")⟩
theorem rule_99a294d7202d_3 (e : Evidence) :
    matched (review check_99a294d7202d_3 e) ↔ (e check_99a294d7202d_3).withinArea "本市行政区域内" = .yes ∧
      (e check_99a294d7202d_3).excluded = .no ∧
      ((e check_99a294d7202d_3).primary "户外广告设置" = .yes ∨ extensionFact check_99a294d7202d_3 (e check_99a294d7202d_3) = .yes) :=
  review_iff check_99a294d7202d_3 e
example : tests check_99a294d7202d_3 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市敬老优待规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ec85e8346faa
原文节选
第二条（节选）　本市行政区域内敬老优待及相关活动适用本规定。
地域与主事项核对
-/
def check_6506d34250ff_2 : Rule := ⟨"本市行政区域内", "敬老优待及相关活动", none⟩
theorem rule_6506d34250ff_2 (e : Evidence) :
    matched (review check_6506d34250ff_2 e) ↔ (e check_6506d34250ff_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6506d34250ff_2).excluded = .no ∧
      ((e check_6506d34250ff_2).primary "敬老优待及相关活动" = .yes ∨ extensionFact check_6506d34250ff_2 (e check_6506d34250ff_2) = .yes) :=
  review_iff check_6506d34250ff_2 e
example : tests check_6506d34250ff_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第二条（节选）　本市行政区域内机动车停车场的规划、建设、设置、使用，以及停车秩序、停车服务适用本条例。
地域与主事项核对
-/
def check_e298ba20766e_2 : Rule := ⟨"本市行政区域内", "机动车停车场的规划、建设、设置、使用，以及停车秩序、停车服务", none⟩
theorem rule_e298ba20766e_2 (e : Evidence) :
    matched (review check_e298ba20766e_2 e) ↔ (e check_e298ba20766e_2).withinArea "本市行政区域内" = .yes ∧
      (e check_e298ba20766e_2).excluded = .no ∧
      ((e check_e298ba20766e_2).primary "机动车停车场的规划、建设、设置、使用，以及停车秩序、停车服务" = .yes ∨ extensionFact check_e298ba20766e_2 (e check_e298ba20766e_2) = .yes) :=
  review_iff check_e298ba20766e_2 e
example : tests check_e298ba20766e_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448cc6c407fd7
原文节选
第二条（节选）　本市行政区域内的机动车和非道路移动机械排气污染防治适用本条例。
地域与主事项核对
-/
def check_ae33cec9d551_2 : Rule := ⟨"本市行政区域内", "的机动车和非道路移动机械排气污染防治", none⟩
theorem rule_ae33cec9d551_2 (e : Evidence) :
    matched (review check_ae33cec9d551_2 e) ↔ (e check_ae33cec9d551_2).withinArea "本市行政区域内" = .yes ∧
      (e check_ae33cec9d551_2).excluded = .no ∧
      ((e check_ae33cec9d551_2).primary "的机动车和非道路移动机械排气污染防治" = .yes ∨ extensionFact check_ae33cec9d551_2 (e check_ae33cec9d551_2) = .yes) :=
  review_iff check_ae33cec9d551_2 e
example : tests check_ae33cec9d551_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市村镇建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d0a69fb76011a
原文节选
第二条（节选）　本市行政区域内的村镇建设和管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_d93acc19c5bc_2 : Rule := ⟨"本市行政区域内", "的村镇建设", (some "和管理活动")⟩
theorem rule_d93acc19c5bc_2 (e : Evidence) :
    matched (review check_d93acc19c5bc_2 e) ↔ (e check_d93acc19c5bc_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d93acc19c5bc_2).excluded = .no ∧
      ((e check_d93acc19c5bc_2).primary "的村镇建设" = .yes ∨ extensionFact check_d93acc19c5bc_2 (e check_d93acc19c5bc_2) = .yes) :=
  review_iff check_d93acc19c5bc_2 e
example : tests check_d93acc19c5bc_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市查处摩托车和非机动车非法载客若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176096748fa3b07
原文节选
第二条（节选）　本市行政区域内查处摩托车和非机动车非法载客的活动适用本规定。
地域与主事项核对
-/
def check_997c5f3dffac_2 : Rule := ⟨"本市行政区域内", "查处摩托车和非机动车非法载客的活动", none⟩
theorem rule_997c5f3dffac_2 (e : Evidence) :
    matched (review check_997c5f3dffac_2 e) ↔ (e check_997c5f3dffac_2).withinArea "本市行政区域内" = .yes ∧
      (e check_997c5f3dffac_2).excluded = .no ∧
      ((e check_997c5f3dffac_2).primary "查处摩托车和非机动车非法载客的活动" = .yes ∨ extensionFact check_997c5f3dffac_2 (e check_997c5f3dffac_2) = .yes) :=
  review_iff check_997c5f3dffac_2 e
example : tests check_997c5f3dffac_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第二条（节选）　本市行政区域内秦岭生态环境保护和其他与秦岭生态环境保护有关的活动适用本条例。
地域与主事项核对
-/
def check_d3c2dd0ec7f5_2 : Rule := ⟨"本市行政区域内", "秦岭生态环境保护和其他与秦岭生态环境保护有关的活动", none⟩
theorem rule_d3c2dd0ec7f5_2 (e : Evidence) :
    matched (review check_d3c2dd0ec7f5_2 e) ↔ (e check_d3c2dd0ec7f5_2).withinArea "本市行政区域内" = .yes ∧
      (e check_d3c2dd0ec7f5_2).excluded = .no ∧
      ((e check_d3c2dd0ec7f5_2).primary "秦岭生态环境保护和其他与秦岭生态环境保护有关的活动" = .yes ∨ extensionFact check_d3c2dd0ec7f5_2 (e check_d3c2dd0ec7f5_2) = .yes) :=
  review_iff check_d3c2dd0ec7f5_2 e
example : tests check_d3c2dd0ec7f5_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《西安市行政审批中介服务规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900c0c797972cd
原文节选
第三条（节选）　在本市行政区域内开展中介服务适用本规定。
地域与主事项核对
-/
def check_9e51e4e5653c_3 : Rule := ⟨"本市行政区域内", "开展中介服务", none⟩
theorem rule_9e51e4e5653c_3 (e : Evidence) :
    matched (review check_9e51e4e5653c_3 e) ↔ (e check_9e51e4e5653c_3).withinArea "本市行政区域内" = .yes ∧
      (e check_9e51e4e5653c_3).excluded = .no ∧
      ((e check_9e51e4e5653c_3).primary "开展中介服务" = .yes ∨ extensionFact check_9e51e4e5653c_3 (e check_9e51e4e5653c_3) = .yes) :=
  review_iff check_9e51e4e5653c_3 e
example : tests check_9e51e4e5653c_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
