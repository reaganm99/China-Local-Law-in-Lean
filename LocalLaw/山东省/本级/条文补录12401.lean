import LocalLaw.ActingAuthority

/- 节选“由”指定的办理关系。先在外部按原文核实前提、地域、时间、例外和权限分工。
未拆开的主体短语按完整的适用分工核实，不能由列名推定任一主体都能独自办理。
“或者”须在同一方核实权限和办理记录。“会同”须有牵头办理、另一方参与及共同办理的材料。
只查材料对应，不从办理记录推断应当办理、获准或法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActingAuthority

/- 《山东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0fede61229e3
原文节选
第七十二条（节选）　省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，由主席团发布省人民代表大会公告予以公布。
明列经办方与办理记录
-/
def check_54d1c01650ec_72 : Rule :=
  ⟨"省人民代表大会选举的省人民代表大会常务委员会主任、副主任、秘书长、委员，省长、副省长，省监察委员会主任，省高级人民法院院长，省人民检察院检察长，通过的省人民代表大会专门委员会成员，选举的本省出席全国人民代表大会代表名单，", "主席团", .listed, "发布省人民代表大会公告予以公布"⟩
theorem rule_54d1c01650ec_72 (e : Evidence) :
    recorded check_54d1c01650ec_72 e = true ↔ e.inScope check_54d1c01650ec_72.context = true ∧
      e.sameMatter = true ∧ required check_54d1c01650ec_72 e :=
  recorded_iff check_54d1c01650ec_72 e
example : tests check_54d1c01650ec_72 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第三十四条（节选）　违反本条例规定，国有独资企业、国有独资公司的董事、高级管理人员未经批准在其他企业、事业单位和经济组织兼职或者擅自领取兼职报酬的，由国有资产监督管理机构责令改正，并依法给予处分。
明列经办方与办理记录
-/
def check_d4ffc7ba2a70_34 : Rule :=
  ⟨"违反本条例规定，国有独资企业、国有独资公司的董事、高级管理人员未经批准在其他企业、事业单位和经济组织兼职或者擅自领取兼职报酬的，", "国有资产监督管理机构", .listed, "责令改正，并依法给予处分"⟩
theorem rule_d4ffc7ba2a70_34 (e : Evidence) :
    recorded check_d4ffc7ba2a70_34 e = true ↔ e.inScope check_d4ffc7ba2a70_34.context = true ∧
      e.sameMatter = true ∧ required check_d4ffc7ba2a70_34 e :=
  recorded_iff check_d4ffc7ba2a70_34 e
example : tests check_d4ffc7ba2a70_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省企业职工代表大会条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019a99c82ffc4c9a
原文节选
第二十九条（节选）　工会工作人员违反本条例规定，妨碍职工行使民主管理权力、损害职工合法权益的，由同级工会或者上级工会责令改正，或者予以处分。
备选经办方的同案记录
-/
def check_fcd91a0acfee_29 : Rule :=
  ⟨"工会工作人员违反本条例规定，妨碍职工行使民主管理权力、损害职工合法权益的，", "同级工会", .either "上级工会", "责令改正，或者予以处分"⟩
theorem rule_fcd91a0acfee_29 (e : Evidence) :
    recorded check_fcd91a0acfee_29 e = true ↔ e.inScope check_fcd91a0acfee_29.context = true ∧
      e.sameMatter = true ∧ required check_fcd91a0acfee_29 e :=
  recorded_iff check_fcd91a0acfee_29 e
example : tests check_fcd91a0acfee_29 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《山东省军事设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016854c789480d9c
原文节选
第五十一条（节选）　违反本条例规定，在军用机场净空保护区域内修建超出军用机场净空保护标准的建筑物、构筑物或者其他设施的，由城乡规划主管部门责令限期拆除超高部分。
明列经办方与办理记录
-/
def check_09fa367ed826_51 : Rule :=
  ⟨"违反本条例规定，在军用机场净空保护区域内修建超出军用机场净空保护标准的建筑物、构筑物或者其他设施的，", "城乡规划主管部门", .listed, "责令限期拆除超高部分"⟩
theorem rule_09fa367ed826_51 (e : Evidence) :
    recorded check_09fa367ed826_51 e = true ↔ e.inScope check_09fa367ed826_51.context = true ∧
      e.sameMatter = true ∧ required check_09fa367ed826_51 e :=
  recorded_iff check_09fa367ed826_51 e
example : tests check_09fa367ed826_51 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第八条（节选）　省、设区的市、县(市、区)三级志书二十年左右编修一次，编纂任务由省人民政府统一部署。
明列经办方与办理记录
-/
def check_c0ce3d3cc229_8 : Rule :=
  ⟨"省、设区的市、县(市、区)三级志书二十年左右编修一次，编纂任务", "省人民政府", .listed, "统一部署"⟩
theorem rule_c0ce3d3cc229_8 (e : Evidence) :
    recorded check_c0ce3d3cc229_8 e = true ↔ e.inScope check_c0ce3d3cc229_8.context = true ∧
      e.sameMatter = true ∧ required check_c0ce3d3cc229_8 e :=
  recorded_iff check_c0ce3d3cc229_8 e
example : tests check_c0ce3d3cc229_8 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbc1f59924d2
原文节选
第三十八条（节选）　国家和省审批或者核准的建设项目，经项目所在地城市、县城乡规划主管部门初审同意后，由省城乡规划主管部门核发建设项目选址意见书。
明列经办方与办理记录
-/
def check_7633544400d9_38 : Rule :=
  ⟨"国家和省审批或者核准的建设项目，经项目所在地城市、县城乡规划主管部门初审同意后，", "省城乡规划主管部门", .listed, "核发建设项目选址意见书"⟩
theorem rule_7633544400d9_38 (e : Evidence) :
    recorded check_7633544400d9_38 e = true ↔ e.inScope check_7633544400d9_38.context = true ∧
      e.sameMatter = true ∧ required check_7633544400d9_38 e :=
  recorded_iff check_7633544400d9_38 e
example : tests check_7633544400d9_38 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a01e8ac3483aeb
原文节选
第四十七条（节选）　被继承人死亡，继承人之外符合法定条件可以分给适当遗产的妇女，可以与继承人平等协商确定遗产分割的份额，协商不成的，由人民调解委员会调解或者向人民法院提起诉讼。
明列经办方与办理记录
-/
def check_4a21d4f72ac0_47 : Rule :=
  ⟨"被继承人死亡，继承人之外符合法定条件可以分给适当遗产的妇女，可以与继承人平等协商确定遗产分割的份额，协商不成的，", "人民调解委员会", .listed, "调解或者向人民法院提起诉讼"⟩
theorem rule_4a21d4f72ac0_47 (e : Evidence) :
    recorded check_4a21d4f72ac0_47 e = true ↔ e.inScope check_4a21d4f72ac0_47.context = true ∧
      e.sameMatter = true ∧ required check_4a21d4f72ac0_47 e :=
  recorded_iff check_4a21d4f72ac0_47 e
example : tests check_4a21d4f72ac0_47 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第四条（节选）　乡（镇）农村集体经济组织不健全的，可由乡（镇）人民政府管理。
明列经办方与办理记录
-/
def check_feb9c044a4c4_4 : Rule :=
  ⟨"乡（镇）农村集体经济组织不健全的，可", "乡（镇）人民政府", .listed, "管理"⟩
theorem rule_feb9c044a4c4_4 (e : Evidence) :
    recorded check_feb9c044a4c4_4 e = true ↔ e.inScope check_feb9c044a4c4_4.context = true ∧
      e.sameMatter = true ∧ required check_feb9c044a4c4_4 e :=
  recorded_iff check_feb9c044a4c4_4 e
example : tests check_feb9c044a4c4_4 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287262883067
原文节选
第十五条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按本办法的规定缴纳耕地开垦费，由省人民政府土地行政主管部门组织开垦。
明列经办方与办理记录
-/
def check_feb9c044a4c4_15 : Rule :=
  ⟨"没有条件开垦或者开垦的耕地不符合要求的，应当按本办法的规定缴纳耕地开垦费，", "省人民政府土地行政主管部门", .listed, "组织开垦"⟩
theorem rule_feb9c044a4c4_15 (e : Evidence) :
    recorded check_feb9c044a4c4_15 e = true ↔ e.inScope check_feb9c044a4c4_15.context = true ∧
      e.sameMatter = true ∧ required check_feb9c044a4c4_15 e :=
  recorded_iff check_feb9c044a4c4_15 e
example : tests check_feb9c044a4c4_15 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128272ec669e4
原文节选
第二十二条（节选）　对违反《教师法》和本办法的行为，《教师法》和有关法律、法规没有处理规定的，由人民政府或者有关主管部门责令其限期改正，并对有关责任人员给予处分。
备选经办方的同案记录
-/
def check_cf515eb8c550_22 : Rule :=
  ⟨"对违反《教师法》和本办法的行为，《教师法》和有关法律、法规没有处理规定的，", "人民政府", .either "有关主管部门", "责令其限期改正，并对有关责任人员给予处分"⟩
theorem rule_cf515eb8c550_22 (e : Evidence) :
    recorded check_cf515eb8c550_22 e = true ↔ e.inScope check_cf515eb8c550_22.context = true ∧
      e.sameMatter = true ∧ required check_cf515eb8c550_22 e :=
  recorded_iff check_cf515eb8c550_22 e
example : tests check_cf515eb8c550_22 =
    [true, false, false, false, false, false, false, true, true, true, true, true] := by rfl

/- 《山东省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02529b66e0a
原文节选
第三十四条（节选）　违反本办法规定，私增渔船功率的，由县级以上人民政府渔业行政主管部门按照无捕捞许可证的有关规定依法处理。
明列经办方与办理记录
-/
def check_18009cbf8e22_34 : Rule :=
  ⟨"违反本办法规定，私增渔船功率的，", "县级以上人民政府渔业行政主管部门", .listed, "按照无捕捞许可证的有关规定依法处理"⟩
theorem rule_18009cbf8e22_34 (e : Evidence) :
    recorded check_18009cbf8e22_34 e = true ↔ e.inScope check_18009cbf8e22_34.context = true ∧
      e.sameMatter = true ∧ required check_18009cbf8e22_34 e :=
  recorded_iff check_18009cbf8e22_34 e
example : tests check_18009cbf8e22_34 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六十七条（节选）　违反本条例规定，提供虚假材料骗取登记或者认定为慈善组织的，由原登记、认定的部门撤销登记或者认定，并向社会公布。
明列经办方与办理记录
-/
def check_5f75e283cdf8_67 : Rule :=
  ⟨"违反本条例规定，提供虚假材料骗取登记或者认定为慈善组织的，", "原登记、认定的部门", .listed, "撤销登记或者认定，并向社会公布"⟩
theorem rule_5f75e283cdf8_67 (e : Evidence) :
    recorded check_5f75e283cdf8_67 e = true ↔ e.inScope check_5f75e283cdf8_67.context = true ∧
      e.sameMatter = true ∧ required check_5f75e283cdf8_67 e :=
  recorded_iff check_5f75e283cdf8_67 e
example : tests check_5f75e283cdf8_67 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第十条（节选）　执行委员会是理事会的常设执行机构，其人员组成由理事会决定，向理事会负责并报告工作。
明列经办方与办理记录
-/
def check_4a2b9f1a077d_10 : Rule :=
  ⟨"执行委员会是理事会的常设执行机构，其人员组成", "理事会", .listed, "决定，向理事会负责并报告工作"⟩
theorem rule_4a2b9f1a077d_10 (e : Evidence) :
    recorded check_4a2b9f1a077d_10 e = true ↔ e.inScope check_4a2b9f1a077d_10.context = true ∧
      e.sameMatter = true ∧ required check_4a2b9f1a077d_10 e :=
  recorded_iff check_4a2b9f1a077d_10 e
example : tests check_4a2b9f1a077d_10 =
    [true, false, false, false, false, false, false, true, false, true, true, true] := by rfl

end LocalLaw.Supplement
