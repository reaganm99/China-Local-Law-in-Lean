import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《宿州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560cc4127718c
原文节选
第十九条（节选）　市、县（区）人民政府司法行政部门应当综合运用律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，创新公共法律服务模式，在商事、金融、知识产权、生态环境保护、劳动争议等领域提供便捷优质的法律服务。
层级履行核对
-/
def check_6504949c0f4e_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "司法行政部门"), false, .duty, "综合运用律师、公证、司法鉴定、仲裁、调解、法律援助等公共法律服务资源，创新公共法律服务模式，在商事、金融、知识产权、生态环境保护、劳动争议等领域提供便捷优质的法律服务"⟩
theorem rule_6504949c0f4e_19 (e : Evidence) :
    review check_6504949c0f4e_19 e = .differentLevel ↔
    (e check_6504949c0f4e_19).area = .yes ∧ ∃ k, (e check_6504949c0f4e_19).category = some k ∧
      k ∉ check_6504949c0f4e_19.named := other_level_iff check_6504949c0f4e_19 e
example : tests check_6504949c0f4e_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

/- 《宿州市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a085353ba22d53
原文节选
第二十二条（节选）　市、县（区）人民政府应当加快建立健全餐厨废弃物资源化利用和厨余垃圾计量收费制度。
层级履行核对
-/
def check_a359bb679691_22 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "加快建立健全餐厨废弃物资源化利用和厨余垃圾计量收费制度"⟩
theorem rule_a359bb679691_22 (e : Evidence) :
    review check_a359bb679691_22 e = .differentLevel ↔
    (e check_a359bb679691_22).area = .yes ∧ ∃ k, (e check_a359bb679691_22).category = some k ∧
      k ∉ check_a359bb679691_22.named := other_level_iff check_a359bb679691_22 e
example : tests check_a359bb679691_22 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第二十六条（节选）　市、县（区）人民政府及其有关部门应当将淮海战役红色资源传承弘扬融入文化旅游活动，利用车站、行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地。
层级履行核对
-/
def check_194f2de6a466_26 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "有关部门"), true, .duty, "将淮海战役红色资源传承弘扬融入文化旅游活动，利用车站、行业窗口、办公楼宇等公共空间，拓展淮海战役红色资源宣传阵地"⟩
theorem rule_194f2de6a466_26 (e : Evidence) :
    review check_194f2de6a466_26 e = .differentLevel ↔
    (e check_194f2de6a466_26).area = .yes ∧ ∃ k, (e check_194f2de6a466_26).category = some k ∧
      k ∉ check_194f2de6a466_26.named := other_level_iff check_194f2de6a466_26 e
example : tests check_194f2de6a466_26 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .fulfilled, .pending] := by rfl

/- 《宿州市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534833f2d4e
原文节选
第十五条（节选）　市、县（区）人民政府水行政主管部门应当会同生态环境、自然资源和规划、城市管理、住房和城乡建设等有关部门，根据本市水资源综合规划、水功能区划和有关技术规范提出确定集中式饮用水水源地的意见，报本级人民政府批准。
层级履行核对
-/
def check_3287b0b949c7_15 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], (some "水行政主管部门"), false, .duty, "会同生态环境、自然资源和规划、城市管理、住房和城乡建设等有关部门，根据本市水资源综合规划、水功能区划和有关技术规范提出确定集中式饮用水水源地的意见，报本级人民政府批准"⟩
theorem rule_3287b0b949c7_15 (e : Evidence) :
    review check_3287b0b949c7_15 e = .differentLevel ↔
    (e check_3287b0b949c7_15).area = .yes ∧ ∃ k, (e check_3287b0b949c7_15).category = some k ∧
      k ∉ check_3287b0b949c7_15.named := other_level_iff check_3287b0b949c7_15 e
example : tests check_3287b0b949c7_15 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .differentBody, .fulfilled, .differentBody] := by rfl

end LocalLaw.Supplement
