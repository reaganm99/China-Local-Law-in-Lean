import LocalLaw.TerritorialBranches

/- 核对适用范围首句明列的地域和事项，单独核对另列的相关管理活动。
原文地域以该法规指称为准。首句外的限制、特别规定及例外由外部核实。
主要事项与另列活动均命中时保留两项。不拆分的列举、条件和定义须按原文整体判断。
未命中只表示本句未提供匹配项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TerritorialBranches

/- 《济南市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0f9ab30be
原文节选
第二条（节选）　本市行政区域内企业民主管理活动适用本条例。
地域与主事项核对
-/
def check_441b8cf717e2_2 : Rule := ⟨"本市行政区域内", "企业民主管理活动", none⟩
theorem rule_441b8cf717e2_2 (e : Evidence) :
    matched (review check_441b8cf717e2_2 e) ↔ (e check_441b8cf717e2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_441b8cf717e2_2).excluded = .no ∧
      ((e check_441b8cf717e2_2).primary "企业民主管理活动" = .yes ∨ extensionFact check_441b8cf717e2_2 (e check_441b8cf717e2_2) = .yes) :=
  review_iff check_441b8cf717e2_2 e
example : tests check_441b8cf717e2_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市促进企业技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197873148051be1
原文节选
第三条（节选）　本市行政区域内的促进企业技术进步活动适用本条例。
地域与主事项核对
-/
def check_0a7fa5f7b162_3 : Rule := ⟨"本市行政区域内", "的促进企业技术进步活动", none⟩
theorem rule_0a7fa5f7b162_3 (e : Evidence) :
    matched (review check_0a7fa5f7b162_3 e) ↔ (e check_0a7fa5f7b162_3).withinArea "本市行政区域内" = .yes ∧
      (e check_0a7fa5f7b162_3).excluded = .no ∧
      ((e check_0a7fa5f7b162_3).primary "的促进企业技术进步活动" = .yes ∨ extensionFact check_0a7fa5f7b162_3 (e check_0a7fa5f7b162_3) = .yes) :=
  review_iff check_0a7fa5f7b162_3 e
example : tests check_0a7fa5f7b162_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市农村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3bb3722c6
原文节选
第二条（节选）　本市行政区域内农村公路的规划、建设、养护和管理适用本条例。
地域和管理活动扩展核对
-/
def check_52e8080f99df_2 : Rule := ⟨"本市行政区域内", "农村公路的规划、建设、养护", (some "和管理")⟩
theorem rule_52e8080f99df_2 (e : Evidence) :
    matched (review check_52e8080f99df_2 e) ↔ (e check_52e8080f99df_2).withinArea "本市行政区域内" = .yes ∧
      (e check_52e8080f99df_2).excluded = .no ∧
      ((e check_52e8080f99df_2).primary "农村公路的规划、建设、养护" = .yes ∨ extensionFact check_52e8080f99df_2 (e check_52e8080f99df_2) = .yes) :=
  review_iff check_52e8080f99df_2 e
example : tests check_52e8080f99df_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市农村成人教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d476861388
原文节选
第二条（节选）　本规定适用于本市行政区域内的农村成人教育。
地域与主事项核对
-/
def check_90ac9de26bfd_2 : Rule := ⟨"本市行政区域内", "的农村成人教育", none⟩
theorem rule_90ac9de26bfd_2 (e : Evidence) :
    matched (review check_90ac9de26bfd_2 e) ↔ (e check_90ac9de26bfd_2).withinArea "本市行政区域内" = .yes ∧
      (e check_90ac9de26bfd_2).excluded = .no ∧
      ((e check_90ac9de26bfd_2).primary "的农村成人教育" = .yes ∨ extensionFact check_90ac9de26bfd_2 (e check_90ac9de26bfd_2) = .yes) :=
  review_iff check_90ac9de26bfd_2 e
example : tests check_90ac9de26bfd_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2431a3212
原文节选
第三条（节选）　本市行政区域内城市公共交通的规划、建设、管理、运营和服务适用本条例。
地域与主事项核对
-/
def check_480ef3e46de0_3 : Rule := ⟨"本市行政区域内", "城市公共交通的规划、建设、管理、运营和服务", none⟩
theorem rule_480ef3e46de0_3 (e : Evidence) :
    matched (review check_480ef3e46de0_3 e) ↔ (e check_480ef3e46de0_3).withinArea "本市行政区域内" = .yes ∧
      (e check_480ef3e46de0_3).excluded = .no ∧
      ((e check_480ef3e46de0_3).primary "城市公共交通的规划、建设、管理、运营和服务" = .yes ∨ extensionFact check_480ef3e46de0_3 (e check_480ef3e46de0_3) = .yes) :=
  review_iff check_480ef3e46de0_3 e
example : tests check_480ef3e46de0_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b3554c4dc092c
原文节选
第二条（节选）　本市行政区域内的宗教事务管理适用本条例。
地域与主事项核对
-/
def check_4ffb1ac4cf33_2 : Rule := ⟨"本市行政区域内", "的宗教事务管理", none⟩
theorem rule_4ffb1ac4cf33_2 (e : Evidence) :
    matched (review check_4ffb1ac4cf33_2 e) ↔ (e check_4ffb1ac4cf33_2).withinArea "本市行政区域内" = .yes ∧
      (e check_4ffb1ac4cf33_2).excluded = .no ∧
      ((e check_4ffb1ac4cf33_2).primary "的宗教事务管理" = .yes ∨ extensionFact check_4ffb1ac4cf33_2 (e check_4ffb1ac4cf33_2) = .yes) :=
  review_iff check_4ffb1ac4cf33_2 e
example : tests check_4ffb1ac4cf33_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3e1d922ea
原文节选
第二条（节选）　本市行政区域内市政设施的规划、建设、使用、维护及相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_1d68ba7b3e30_2 : Rule := ⟨"本市行政区域内", "市政设施的规划、建设、使用、维护", (some "及相关管理活动")⟩
theorem rule_1d68ba7b3e30_2 (e : Evidence) :
    matched (review check_1d68ba7b3e30_2 e) ↔ (e check_1d68ba7b3e30_2).withinArea "本市行政区域内" = .yes ∧
      (e check_1d68ba7b3e30_2).excluded = .no ∧
      ((e check_1d68ba7b3e30_2).primary "市政设施的规划、建设、使用、维护" = .yes ∨ extensionFact check_1d68ba7b3e30_2 (e check_1d68ba7b3e30_2) = .yes) :=
  review_iff check_1d68ba7b3e30_2 e
example : tests check_1d68ba7b3e30_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df9ef91e7d
原文节选
第二条（节选）　本市行政区域内的志愿者、志愿服务组织及其志愿服务活动适用本条例。
地域与主事项核对
-/
def check_11dc18d790f9_2 : Rule := ⟨"本市行政区域内", "的志愿者、志愿服务组织及其志愿服务活动", none⟩
theorem rule_11dc18d790f9_2 (e : Evidence) :
    matched (review check_11dc18d790f9_2 e) ↔ (e check_11dc18d790f9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_11dc18d790f9_2).excluded = .no ∧
      ((e check_11dc18d790f9_2).primary "的志愿者、志愿服务组织及其志愿服务活动" = .yes ∨ extensionFact check_11dc18d790f9_2 (e check_11dc18d790f9_2) = .yes) :=
  review_iff check_11dc18d790f9_2 e
example : tests check_11dc18d790f9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed8b613d94ad8
原文节选
第二条（节选）　本市行政区域内户外广告和牌匾标识的规划、设置、发布、维护及其相关管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_3dd15d4afca7_2 : Rule := ⟨"本市行政区域内", "户外广告和牌匾标识的规划、设置、发布、维护", (some "及其相关管理活动")⟩
theorem rule_3dd15d4afca7_2 (e : Evidence) :
    matched (review check_3dd15d4afca7_2 e) ↔ (e check_3dd15d4afca7_2).withinArea "本市行政区域内" = .yes ∧
      (e check_3dd15d4afca7_2).excluded = .no ∧
      ((e check_3dd15d4afca7_2).primary "户外广告和牌匾标识的规划、设置、发布、维护" = .yes ∨ extensionFact check_3dd15d4afca7_2 (e check_3dd15d4afca7_2) = .yes) :=
  review_iff check_3dd15d4afca7_2 e
example : tests check_3dd15d4afca7_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市文物保护规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128526a57121e
原文节选
第二条（节选）　本市行政区域内的文物保护适用本规定。
地域与主事项核对
-/
def check_6c4074b13540_2 : Rule := ⟨"本市行政区域内", "的文物保护", none⟩
theorem rule_6c4074b13540_2 (e : Evidence) :
    matched (review check_6c4074b13540_2 e) ↔ (e check_6c4074b13540_2).withinArea "本市行政区域内" = .yes ∧
      (e check_6c4074b13540_2).excluded = .no ∧
      ((e check_6c4074b13540_2).primary "的文物保护" = .yes ∨ extensionFact check_6c4074b13540_2 (e check_6c4074b13540_2) = .yes) :=
  review_iff check_6c4074b13540_2 e
example : tests check_6c4074b13540_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d545ab1448
原文节选
第二条（节选）　本市行政区域内燃气的规划建设、经营使用、设施保护和安全管理适用本条例。
地域与主事项核对
-/
def check_828f9557fba9_2 : Rule := ⟨"本市行政区域内", "燃气的规划建设、经营使用、设施保护和安全管理", none⟩
theorem rule_828f9557fba9_2 (e : Evidence) :
    matched (review check_828f9557fba9_2 e) ↔ (e check_828f9557fba9_2).withinArea "本市行政区域内" = .yes ∧
      (e check_828f9557fba9_2).excluded = .no ∧
      ((e check_828f9557fba9_2).primary "燃气的规划建设、经营使用、设施保护和安全管理" = .yes ∨ extensionFact check_828f9557fba9_2 (e check_828f9557fba9_2) = .yes) :=
  review_iff check_828f9557fba9_2 e
example : tests check_828f9557fba9_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284001357f7d
原文节选
第三条（节选）　本市行政区域内的职业技能鉴定工作适用本条例。
地域与主事项核对
-/
def check_55e8a2cee520_3 : Rule := ⟨"本市行政区域内", "的职业技能鉴定工作", none⟩
theorem rule_55e8a2cee520_3 (e : Evidence) :
    matched (review check_55e8a2cee520_3 e) ↔ (e check_55e8a2cee520_3).withinArea "本市行政区域内" = .yes ∧
      (e check_55e8a2cee520_3).excluded = .no ∧
      ((e check_55e8a2cee520_3).primary "的职业技能鉴定工作" = .yes ∨ extensionFact check_55e8a2cee520_3 (e check_55e8a2cee520_3) = .yes) :=
  review_iff check_55e8a2cee520_3 e
example : tests check_55e8a2cee520_3 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017586f7774951b6
原文节选
第二条（节选）　本市行政区域内的节约用水及其管理活动适用本条例。
地域和管理活动扩展核对
-/
def check_284707f7a9b2_2 : Rule := ⟨"本市行政区域内", "的节约用水", (some "及其管理活动")⟩
theorem rule_284707f7a9b2_2 (e : Evidence) :
    matched (review check_284707f7a9b2_2 e) ↔ (e check_284707f7a9b2_2).withinArea "本市行政区域内" = .yes ∧
      (e check_284707f7a9b2_2).excluded = .no ∧
      ((e check_284707f7a9b2_2).primary "的节约用水" = .yes ∨ extensionFact check_284707f7a9b2_2 (e check_284707f7a9b2_2) = .yes) :=
  review_iff check_284707f7a9b2_2 e
example : tests check_284707f7a9b2_2 =
    [.principal, .related, .both, .noMatch, .related, .pending, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

/- 《济南市钢结构建筑应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba466d23642d
原文节选
第二条（节选）　本市行政区域内莱芜区、钢城区各类公共、公益性建设、工业厂房及房地产开发项目适用本条例。
地域与主事项核对
-/
def check_f3f9f3acdb3d_2 : Rule := ⟨"本市行政区域内", "莱芜区、钢城区各类公共、公益性建设、工业厂房及房地产开发项目", none⟩
theorem rule_f3f9f3acdb3d_2 (e : Evidence) :
    matched (review check_f3f9f3acdb3d_2 e) ↔ (e check_f3f9f3acdb3d_2).withinArea "本市行政区域内" = .yes ∧
      (e check_f3f9f3acdb3d_2).excluded = .no ∧
      ((e check_f3f9f3acdb3d_2).primary "莱芜区、钢城区各类公共、公益性建设、工业厂房及房地产开发项目" = .yes ∨ extensionFact check_f3f9f3acdb3d_2 (e check_f3f9f3acdb3d_2) = .yes) :=
  review_iff check_f3f9f3acdb3d_2 e
example : tests check_f3f9f3acdb3d_2 =
    [.principal, .noMatch, .principal, .noMatch, .pending, .noMatch, .pending, .principal, .outsideArea, .pending, .excepted, .pending] := by rfl

end LocalLaw.Supplement
