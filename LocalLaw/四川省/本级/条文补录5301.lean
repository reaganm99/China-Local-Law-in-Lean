import LocalLaw.ChoiceRoutes

/- 分别核对“可以……，也可以……”明列的两个选项。先核实共同适用范围和主体，
再就所选的那一项核对实际行为、限制及程序。未选择另一项不影响本项核对。
能否兼用、其他路径和最终办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ChoiceRoutes

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十七条（节选）　居民会议可以由本居住地区全体十八周岁以上的居民或者每户派代表参加，也可以由每个居民小组选举代表二至三人参加。
两条可选路径核对
-/
def check_28a1b24ab163_27 : Rule := ⟨"居民会议", "由本居住地区全体十八周岁以上的居民或者每户派代表参加", "由每个居民小组选举代表二至三人参加"⟩
theorem rule_28a1b24ab163_27 (e : Evidence) (choice : Selection) :
    review check_28a1b24ab163_27 e choice = .available ↔ fitsOption check_28a1b24ab163_27 e choice :=
  review_iff check_28a1b24ab163_27 e choice
example : tests check_28a1b24ab163_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第二十五条（节选）　议案可以在会议举行期间提出，也可以在会议举行前提出。
两条可选路径核对
-/
def check_9e9f764b8b56_25 : Rule := ⟨"议案", "在会议举行期间提出", "在会议举行前提出"⟩
theorem rule_9e9f764b8b56_25 (e : Evidence) (choice : Selection) :
    review check_9e9f764b8b56_25 e choice = .available ↔ fitsOption check_9e9f764b8b56_25 e choice :=
  review_iff check_9e9f764b8b56_25 e choice
example : tests check_9e9f764b8b56_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第七条（节选）　旁听公民对会议审议、讨论的事项有建议意见的，可以以口头或者书面形式向省人民代表大会秘书处或者省人民代表大会常务委员会办公厅反映，也可以通过参加旁听公民座谈会提出。
两条可选路径核对
-/
def check_b5e5433c1ca5_7 : Rule := ⟨"旁听公民对会议审议、讨论的事项有建议意见的，", "以口头或者书面形式向省人民代表大会秘书处或者省人民代表大会常务委员会办公厅反映", "通过参加旁听公民座谈会提出"⟩
theorem rule_b5e5433c1ca5_7 (e : Evidence) (choice : Selection) :
    review check_b5e5433c1ca5_7 e choice = .available ↔ fitsOption check_b5e5433c1ca5_7 e choice :=
  review_iff check_b5e5433c1ca5_7 e choice
example : tests check_b5e5433c1ca5_7 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第三十条（节选）　对资源性和经营性资产，农村集体经济组织可以依法将资产经营权采取承包、出租（转包）、入股、联营合作等方式进行经营，也可以自主经营。
两条可选路径核对
-/
def check_54a20cbc41e7_30 : Rule := ⟨"对资源性和经营性资产，农村集体经济组织", "依法将资产经营权采取承包、出租（转包）、入股、联营合作等方式进行经营", "自主经营"⟩
theorem rule_54a20cbc41e7_30 (e : Evidence) (choice : Selection) :
    review check_54a20cbc41e7_30 e choice = .available ↔ fitsOption check_54a20cbc41e7_30 e choice :=
  review_iff check_54a20cbc41e7_30 e choice
example : tests check_54a20cbc41e7_30 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十四条（节选）　被征收人对补偿决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_22082081f069_44 : Rule := ⟨"被征收人对补偿决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_22082081f069_44 (e : Evidence) (choice : Selection) :
    review check_22082081f069_44 e choice = .available ↔ fitsOption check_22082081f069_44 e choice :=
  review_iff check_22082081f069_44 e choice
example : tests check_22082081f069_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873be7431b1
原文节选
第六条（节选）　上级国土资源行政主管部门对下级国土资源行政主管部门制定的与土地管理法律、法规、规章相抵触的规范性文件和其他文件，可以责令其修改或者撤销，也可以直接撤销或者向下级人民政府提出撤销的建议。
两条可选路径核对
-/
def check_adafe324f6f5_6 : Rule := ⟨"上级国土资源行政主管部门对下级国土资源行政主管部门制定的与土地管理法律、法规、规章相抵触的规范性文件和其他文件，", "责令其修改或者撤销", "直接撤销或者向下级人民政府提出撤销的建议"⟩
theorem rule_adafe324f6f5_6 (e : Evidence) (choice : Selection) :
    review check_adafe324f6f5_6 e choice = .available ↔ fitsOption check_adafe324f6f5_6 e choice :=
  review_iff check_adafe324f6f5_6 e choice
example : tests check_adafe324f6f5_6 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省城市居民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b5086ca2e72
原文节选
第二十七条（节选）　居民委员会选举，可以按主任、副主任、委员的顺序分别进行，也可以一次性投票选举主任、副主任和委员。
两条可选路径核对
-/
def check_460ad363fe79_27 : Rule := ⟨"居民委员会选举，", "按主任、副主任、委员的顺序分别进行", "一次性投票选举主任、副主任和委员"⟩
theorem rule_460ad363fe79_27 (e : Evidence) (choice : Selection) :
    review check_460ad363fe79_27 e choice = .available ↔ fitsOption check_460ad363fe79_27 e choice :=
  review_iff check_460ad363fe79_27 e choice
example : tests check_460ad363fe79_27 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第四十三条（节选）　公民、法人或者其他组织对执法部门作出的具体行政行为不服的，可以在法定期限内依法向本级人民政府或者上级人民政府主管部门申请行政复议，也可以依法向人民法院提起行政诉讼。
两条可选路径核对
-/
def check_4e3d0b87b23a_43 : Rule := ⟨"公民、法人或者其他组织对执法部门作出的具体行政行为不服的，", "在法定期限内依法向本级人民政府或者上级人民政府主管部门申请行政复议", "依法向人民法院提起行政诉讼"⟩
theorem rule_4e3d0b87b23a_43 (e : Evidence) (choice : Selection) :
    review check_4e3d0b87b23a_43 e choice = .available ↔ fitsOption check_4e3d0b87b23a_43 e choice :=
  review_iff check_4e3d0b87b23a_43 e choice
example : tests check_4e3d0b87b23a_43 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第三十九条（节选）　宗教教职人员由宗教活动场所推荐、全省性宗教团体审核，报省人民政府宗教事务部门备案后，可以进入宗教院校培养，也可以进入依法举办的其他学校及教育机构接受继续教育。
两条可选路径核对
-/
def check_41b71eea06fb_39 : Rule := ⟨"宗教教职人员由宗教活动场所推荐、全省性宗教团体审核，报省人民政府宗教事务部门备案后，", "进入宗教院校培养", "进入依法举办的其他学校及教育机构接受继续教育"⟩
theorem rule_41b71eea06fb_39 (e : Evidence) (choice : Selection) :
    review check_41b71eea06fb_39 e choice = .available ↔ fitsOption check_41b71eea06fb_39 e choice :=
  review_iff check_41b71eea06fb_39 e choice
example : tests check_41b71eea06fb_39 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ae0a2ed07ab
原文节选
第二十五条（节选）　教育督导机构根据教育发展需要或者本级人民政府的要求，可以就本条例第十九条和第二十条规定的一项或者几项事项对被督导单位实施专项督导，也可以就所有事项实施综合督导。
两条可选路径核对
-/
def check_caffaa55116a_25 : Rule := ⟨"教育督导机构根据教育发展需要或者本级人民政府的要求，", "就本条例第十九条和第二十条规定的一项或者几项事项对被督导单位实施专项督导", "就所有事项实施综合督导"⟩
theorem rule_caffaa55116a_25 (e : Evidence) (choice : Selection) :
    review check_caffaa55116a_25 e choice = .available ↔ fitsOption check_caffaa55116a_25 e choice :=
  review_iff check_caffaa55116a_25 e choice
example : tests check_caffaa55116a_25 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省村民委员会选举条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b5ef2542e64
原文节选
第二十九条（节选）　村民委员会选举，可以按主任、副主任、委员的顺序分别进行，也可以一次性投票选举主任、副主任和委员。
两条可选路径核对
-/
def check_68b2532774be_29 : Rule := ⟨"村民委员会选举，", "按主任、副主任、委员的顺序分别进行", "一次性投票选举主任、副主任和委员"⟩
theorem rule_68b2532774be_29 (e : Evidence) (choice : Selection) :
    review check_68b2532774be_29 e choice = .available ↔ fitsOption check_68b2532774be_29 e choice :=
  review_iff check_68b2532774be_29 e choice
example : tests check_68b2532774be_29 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四十一条（节选）　当事人对行政处罚决定不服的，可以依法申请行政复议，也可以依法提起行政诉讼。
两条可选路径核对
-/
def check_e3255757ff90_41 : Rule := ⟨"当事人对行政处罚决定不服的，", "依法申请行政复议", "依法提起行政诉讼"⟩
theorem rule_e3255757ff90_41 (e : Evidence) (choice : Selection) :
    review check_e3255757ff90_41 e choice = .available ↔ fitsOption check_e3255757ff90_41 e choice :=
  review_iff check_e3255757ff90_41 e choice
example : tests check_e3255757ff90_41 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第四十六条（节选）　当事人可以依据协议就消费争议向仲裁机构提起仲裁，也可以向人民法院提起诉讼。
两条可选路径核对
-/
def check_4ba3cd5029e6_46 : Rule := ⟨"当事人", "依据协议就消费争议向仲裁机构提起仲裁", "向人民法院提起诉讼"⟩
theorem rule_4ba3cd5029e6_46 (e : Evidence) (choice : Selection) :
    review check_4ba3cd5029e6_46 e choice = .available ↔ fitsOption check_4ba3cd5029e6_46 e choice :=
  review_iff check_4ba3cd5029e6_46 e choice
example : tests check_4ba3cd5029e6_46 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821e0a163b7
原文节选
第四十四条（节选）　当事人对具体行政行为不服的，可以依法申请行政复议，也可以直接向人民法院起诉。
两条可选路径核对
-/
def check_0f49f4e0d995_44 : Rule := ⟨"当事人对具体行政行为不服的，", "依法申请行政复议", "直接向人民法院起诉"⟩
theorem rule_0f49f4e0d995_44 (e : Evidence) (choice : Selection) :
    review check_0f49f4e0d995_44 e choice = .available ↔ fitsOption check_0f49f4e0d995_44 e choice :=
  review_iff check_0f49f4e0d995_44 e choice
example : tests check_0f49f4e0d995_44 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第十九条（节选）　已划给农村村民造林的自留山、责任山，可以在自愿互利的前提下实行合作造林，也可以经农村集体经济组织同意后转包给他人造林。
两条可选路径核对
-/
def check_e5ac3e7d973e_19 : Rule := ⟨"已划给农村村民造林的自留山、责任山，", "在自愿互利的前提下实行合作造林", "经农村集体经济组织同意后转包给他人造林"⟩
theorem rule_e5ac3e7d973e_19 (e : Evidence) (choice : Selection) :
    review check_e5ac3e7d973e_19 e choice = .available ↔ fitsOption check_e5ac3e7d973e_19 e choice :=
  review_iff check_e5ac3e7d973e_19 e choice
example : tests check_e5ac3e7d973e_19 =
    [.available, .conditionAbsent, .conditionAbsent, .available, .pending, .pending, .separateReview,
     .outside, .pending, .wrongActor, .pending, .notThisRoute, .pending] := by rfl

end LocalLaw.Supplement
