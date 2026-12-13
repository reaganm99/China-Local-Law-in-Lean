import LocalLaw.PairedChoices

/- 仅核对“或者”所连接的两种情形。两侧文字用于定位，须先依全文补足共用成分和省略的对象。
外部确认主体、适用前提、例外及同一事项。对每一分支核实是否符合该分支条件且已出现完整行为。
仅当两支均明确未发生时记录两支都未出现。选项的未采用不作违反处理。其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedChoices
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区城市房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f287d15d911a6
原文节选
第四十七条（节选）　登记机构办理注销登记，应当收回原房屋权属证书、登记证明或者公告原房屋权属证书、证明文件作废。
义务中的两个备选分支
-/
def check_9305dbd0e8f0_47 : Rule :=
  ⟨"登记机构办理注销登记，应当收回原房屋权属证书、登记证明或者公告原房屋权属证书、证明文件作废。", .duty, "收回原房屋权属证书、登记证明", "公告原房屋权属证书、证明文件作废"⟩
theorem rule_9305dbd0e8f0_47 (e : Evidence)
    (hs : e.scope check_9305dbd0e8f0_47.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_9305dbd0e8f0_47 e = .dutyBranch ↔
      e.branch check_9305dbd0e8f0_47.left = .yes ∨ e.branch check_9305dbd0e8f0_47.right = .yes :=
  match_iff check_9305dbd0e8f0_47 e hs hm ht
example : tests check_9305dbd0e8f0_47 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区城镇生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd14db1a8303e
原文节选
第三十五条（节选）　生活垃圾转运站内产生的渗沥液，应当集中收集、密闭运输至生活垃圾处理厂（场）或者生活污水处理厂。
义务中的两个备选分支
-/
def check_75d4392dc205_35 : Rule :=
  ⟨"生活垃圾转运站内产生的渗沥液，应当集中收集、密闭运输至生活垃圾处理厂（场）或者生活污水处理厂。", .duty, "集中收集、密闭运输至生活垃圾处理厂（场）", "生活污水处理厂"⟩
theorem rule_75d4392dc205_35 (e : Evidence)
    (hs : e.scope check_75d4392dc205_35.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_75d4392dc205_35 e = .dutyBranch ↔
      e.branch check_75d4392dc205_35.left = .yes ∨ e.branch check_75d4392dc205_35.right = .yes :=
  match_iff check_75d4392dc205_35 e hs hm ht
example : tests check_75d4392dc205_35 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a6a5c7936fa7
原文节选
第五十四条（节选）　常务委员会会议期间，自治区、自治州、设区的市人民代表大会常务委员会组成人员五人以上联名，县（市、区）人民代表大会常务委员会组成人员三人以上联名，可以向常务委员会书面提出对本级人民政府及其部门、监察委员会、人民法院或者人民检察院的质询案。
可选行为中的两个分支
-/
def check_6b08f83b555a_54 : Rule :=
  ⟨"常务委员会会议期间，自治区、自治州、设区的市人民代表大会常务委员会组成人员五人以上联名，县（市、区）人民代表大会常务委员会组成人员三人以上联名，可以向常务委员会书面提出对本级人民政府及其部门、监察委员会、人民法院或者人民检察院的质询案。", .option, "向常务委员会书面提出对本级人民政府及其部门、监察委员会、人民法院", "人民检察院的质询案"⟩
theorem rule_6b08f83b555a_54 (e : Evidence)
    (hs : e.scope check_6b08f83b555a_54.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_6b08f83b555a_54 e = .optionUsed ↔
      e.branch check_6b08f83b555a_54.left = .yes ∨ e.branch check_6b08f83b555a_54.right = .yes :=
  match_iff check_6b08f83b555a_54 e hs hm ht
example : tests check_6b08f83b555a_54 =
    [.optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUsed, .optionUnused, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31b05624162d
原文节选
第十六条（节选）　禁止将淘汰的用能产品、设备、生产工艺转让、出租或者出借给他人使用。
禁令中的两个并列分支
-/
def check_9c5d8ecfc70d_16 : Rule :=
  ⟨"禁止将淘汰的用能产品、设备、生产工艺转让、出租或者出借给他人使用。", .ban, "将淘汰的用能产品、设备、生产工艺转让、出租", "出借给他人使用"⟩
theorem rule_9c5d8ecfc70d_16 (e : Evidence)
    (hs : e.scope check_9c5d8ecfc70d_16.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_9c5d8ecfc70d_16 e = .prohibitedAct ↔
      e.branch check_9c5d8ecfc70d_16.left = .yes ∨ e.branch check_9c5d8ecfc70d_16.right = .yes :=
  match_iff check_9c5d8ecfc70d_16 e hs hm ht
example : tests check_9c5d8ecfc70d_16 =
    [.prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .prohibitedAct, .noProhibitedAct, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d718537c36248
原文节选
第二十八条（节选）　借道通行的车辆，应当让所借道路内正常行驶的车辆或者行人优先通行。
义务中的两个备选分支
-/
def check_bed1f4886268_28 : Rule :=
  ⟨"借道通行的车辆，应当让所借道路内正常行驶的车辆或者行人优先通行。", .duty, "让所借道路内正常行驶的车辆", "行人优先通行"⟩
theorem rule_bed1f4886268_28 (e : Evidence)
    (hs : e.scope check_bed1f4886268_28.passage = .yes) (hm : e.sameMatter = .yes)
    (ht : e.sharedTermsChecked = .yes) :
    review check_bed1f4886268_28 e = .dutyBranch ↔
      e.branch check_bed1f4886268_28.left = .yes ∨ e.branch check_bed1f4886268_28.right = .yes :=
  match_iff check_bed1f4886268_28 e hs hm ht
example : tests check_bed1f4886268_28 =
    [.dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyBranch, .dutyGap, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
