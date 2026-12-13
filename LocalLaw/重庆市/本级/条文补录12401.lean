import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《重庆市乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612853eab11379
原文节选
第三十九条（节选）　乡、民族乡、镇人民代表大会代表，经代表资格审查委员会审查并经主席团确认当选资格有效，由主席团发给代表证书。
明列经办方与办理记录
-/
def check_2469a33f4d6e_39 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表，经代表资格审查委员会审查并经主席团确认当选资格有效，", "主席团", .listed, "发给代表证书"⟩
theorem rule_2469a33f4d6e_39 (e : Evidence) :
    recorded check_2469a33f4d6e_39 e = true ↔ e.inScope check_2469a33f4d6e_39.context = true ∧
      e.sameMatter = true ∧ required check_2469a33f4d6e_39 e :=
  recorded_iff check_2469a33f4d6e_39 e
example : tests check_2469a33f4d6e_39 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf701669a1f56f90670
原文节选
第十二条（节选）　市人大常委会主任会议提出重大事项议案的，由主任会议委托有关人员在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问。
明列经办方与办理记录
-/
def check_2fd623423ffc_12 : Rule :=
  ⟨"市人大常委会主任会议提出重大事项议案的，", "主任会议", .listed, "委托有关人员在市人大常委会会议上作出说明，回答市人大常委会组成人员的询问"⟩
theorem rule_2fd623423ffc_12 (e : Evidence) :
    recorded check_2fd623423ffc_12 e = true ↔ e.inScope check_2fd623423ffc_12.context = true ∧
      e.sameMatter = true ∧ required check_2fd623423ffc_12 e :=
  recorded_iff check_2fd623423ffc_12 e
example : tests check_2fd623423ffc_12 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d852018797641cb5152f
原文节选
第四十八条（节选）　会议纪要由秘书长签发。
明列经办方与办理记录
-/
def check_e4757f3902c2_48 : Rule :=
  ⟨"会议纪要", "秘书长", .listed, "签发"⟩
theorem rule_e4757f3902c2_48 (e : Evidence) :
    recorded check_e4757f3902c2_48 e = true ↔ e.inScope check_e4757f3902c2_48.context = true ∧
      e.sameMatter = true ∧ required check_e4757f3902c2_48 e :=
  recorded_iff check_e4757f3902c2_48 e
example : tests check_e4757f3902c2_48 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180504d17aa36c5
原文节选
第七十五条（节选）　市人民代表大会选举的市人大常委会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会成员，选举的本市出席全国人民代表大会代表名单，由主席团发布市人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_d51fe30272d4_75 : Rule :=
  ⟨"市人民代表大会选举的市人大常委会主任、副主任、秘书长、委员，市人民政府市长、副市长，市监察委员会主任，市高级人民法院院长，市人民检察院检察长，通过的市人民代表大会专门委员会成员，选举的本市出席全国人民代表大会代表名单，", "主席团", .listed, "发布市人民代表大会公告予以公布"⟩
theorem rule_d51fe30272d4_75 (e : Evidence) :
    recorded check_d51fe30272d4_75 e = true ↔ e.inScope check_d51fe30272d4_75.context = true ∧
      e.sameMatter = true ∧ required check_d51fe30272d4_75 e :=
  recorded_iff check_d51fe30272d4_75 e
example : tests check_d51fe30272d4_75 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165407afdde0294
原文节选
第六十二条（节选）　违反本条例规定，未按照保护规划和保护修缮方案的要求进行施工，对历史建筑造成损坏或者对传统格局和历史风貌构成破坏性影响的，由城乡建设部门依照有关法律、法规查处。
明列经办方与办理记录
-/
def check_ddf2fb5a196c_62 : Rule :=
  ⟨"违反本条例规定，未按照保护规划和保护修缮方案的要求进行施工，对历史建筑造成损坏或者对传统格局和历史风貌构成破坏性影响的，", "城乡建设部门", .listed, "依照有关法律、法规查处"⟩
theorem rule_ddf2fb5a196c_62 (e : Evidence) :
    recorded check_ddf2fb5a196c_62 e = true ↔ e.inScope check_ddf2fb5a196c_62.context = true ∧
      e.sameMatter = true ∧ required check_ddf2fb5a196c_62 e :=
  recorded_iff check_ddf2fb5a196c_62 e
example : tests check_ddf2fb5a196c_62 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十六条（节选）　违反本条例第十三条、第十七条规定，房地产开发企业未按照规定公布价格，明码标价对外销售的，由市场监管部门依法查处。
明列经办方与办理记录
-/
def check_5ac1555f3637_56 : Rule :=
  ⟨"违反本条例第十三条、第十七条规定，房地产开发企业未按照规定公布价格，明码标价对外销售的，", "市场监管部门", .listed, "依法查处"⟩
theorem rule_5ac1555f3637_56 (e : Evidence) :
    recorded check_5ac1555f3637_56 e = true ↔ e.inScope check_5ac1555f3637_56.context = true ∧
      e.sameMatter = true ∧ required check_5ac1555f3637_56 e :=
  recorded_iff check_5ac1555f3637_56 e
example : tests check_5ac1555f3637_56 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba387fd56334
原文节选
第十一条（节选）　不符合基层法律服务工作者执业条件而以不正当手段取得法律服务工作者执业证的，由市司法行政部门撤销准予执业的决定，并注销法律服务工作者执业证。
明列经办方与办理记录
-/
def check_6ddbca4bca15_11 : Rule :=
  ⟨"不符合基层法律服务工作者执业条件而以不正当手段取得法律服务工作者执业证的，", "市司法行政部门", .listed, "撤销准予执业的决定，并注销法律服务工作者执业证"⟩
theorem rule_6ddbca4bca15_11 (e : Evidence) :
    recorded check_6ddbca4bca15_11 e = true ↔ e.inScope check_6ddbca4bca15_11.context = true ∧
      e.sameMatter = true ∧ required check_6ddbca4bca15_11 e :=
  recorded_iff check_6ddbca4bca15_11 e
example : tests check_6ddbca4bca15_11 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad46bcc4f48
原文节选
第七十五条（节选）　建制镇、风景名胜区和其它实行城市化管理的区域可参照本条例执行，具体范围由区县（自治县）人民政府划定并公布。
明列经办方与办理记录
-/
def check_2d3be3925d68_75 : Rule :=
  ⟨"建制镇、风景名胜区和其它实行城市化管理的区域可参照本条例执行，具体范围", "区县（自治县）人民政府", .listed, "划定并公布"⟩
theorem rule_2d3be3925d68_75 (e : Evidence) :
    recorded check_2d3be3925d68_75 e = true ↔ e.inScope check_2d3be3925d68_75.context = true ∧
      e.sameMatter = true ∧ required check_2d3be3925d68_75 e :=
  recorded_iff check_2d3be3925d68_75 e
example : tests check_2d3be3925d68_75 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《重庆市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817444257d8
原文节选
第二十六条（节选）　对已获得爱国卫生荣誉称号的单位或个人，已不符合爱国卫生荣誉称号条件的，由授予称号的机关取消其荣誉称号。
明列经办方与办理记录
-/
def check_bd80839530a4_26 : Rule :=
  ⟨"对已获得爱国卫生荣誉称号的单位或个人，已不符合爱国卫生荣誉称号条件的，", "授予称号的机关", .listed, "取消其荣誉称号"⟩
theorem rule_bd80839530a4_26 (e : Evidence) :
    recorded check_bd80839530a4_26 e = true ↔ e.inScope check_bd80839530a4_26.context = true ∧
      e.sameMatter = true ∧ required check_bd80839530a4_26 e :=
  recorded_iff check_bd80839530a4_26 e
example : tests check_bd80839530a4_26 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
