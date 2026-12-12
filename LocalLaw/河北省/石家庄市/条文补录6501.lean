import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《石家庄市公共文明行为条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64f38ff80164f3c5276a0034
原文节选
第二十条（节选）　违反本条例第十条第一项规定，在公共禁烟场所吸烟的，经营管理单位对其予以制止，由卫生行政主管部门责令改正，
明示承办与办理环节
-/
def check_c660a187536d_20 : Rule :=
  ⟨"违反本条例第十条第一项规定，在公共禁烟场所吸烟的，经营管理单位对其予以制止，", false, .department, "卫生行政主管部门", .order, "责令改正"⟩
theorem rule_c660a187536d_20 (e : Evidence) :
    review check_c660a187536d_20 e = .matched ↔ confirmed check_c660a187536d_20 e :=
  matched_iff check_c660a187536d_20 e
example : tests check_c660a187536d_20 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641e1401806a4c2f630fee
原文节选
第四十三条（节选）　在重点管理区城区道路两侧及公共场所携带犬只出户，未对犬只产生的粪便及时清除的，由城市管理综合行政执法部门责令清除并处五十元罚款。
明示承办与办理环节
-/
def check_f99258281e6d_43 : Rule :=
  ⟨"在重点管理区城区道路两侧及公共场所携带犬只出户，未对犬只产生的粪便及时清除的，", false, .department, "城市管理综合行政执法部门", .order, "责令清除并处五十元罚款"⟩
theorem rule_f99258281e6d_43 (e : Evidence) :
    review check_f99258281e6d_43 e = .matched ↔ confirmed check_f99258281e6d_43 e :=
  matched_iff check_f99258281e6d_43 e
example : tests check_f99258281e6d_43 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十三条（节选）　立法规划和立法计划草案由常务委员会法制工作机构提请主任会议研究，
明示承办与办理环节
-/
def check_9c707c404940_13 : Rule :=
  ⟨"立法规划和立法计划草案", false, .agency, "常务委员会法制工作机构", .submission, "提请主任会议研究"⟩
theorem rule_9c707c404940_13 (e : Evidence) :
    review check_9c707c404940_13 e = .matched ↔ confirmed check_9c707c404940_13 e :=
  matched_iff check_9c707c404940_13 e
example : tests check_9c707c404940_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第四十九条（节选）　常务委员会会议一次审议即交付表决的法规案，应当在全体会议上听取提案人的说明，分组会议审议后，由人大法制委员会提出审议结果的报告和表决稿。
明示承办与办理环节
-/
def check_9c707c404940_49 : Rule :=
  ⟨"常务委员会会议一次审议即交付表决的法规案，应当在全体会议上听取提案人的说明，分组会议审议后，", false, .committee, "人大法制委员会", .drafting, "提出审议结果的报告和表决稿"⟩
theorem rule_9c707c404940_49 (e : Evidence) :
    review check_9c707c404940_49 e = .matched ↔ confirmed check_9c707c404940_49 e :=
  matched_iff check_9c707c404940_49 e
example : tests check_9c707c404940_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b19ad5c2e
原文节选
第十三条（节选）　其他镇的控制性详细规划，由镇人民政府组织编制，
明示承办与办理环节
-/
def check_c9f8eb2faa87_13 : Rule :=
  ⟨"其他镇的控制性详细规划，", false, .government, "镇人民政府", .operation, "组织编制"⟩
theorem rule_c9f8eb2faa87_13 (e : Evidence) :
    review check_c9f8eb2faa87_13 e = .matched ↔ confirmed check_c9f8eb2faa87_13 e :=
  matched_iff check_c9f8eb2faa87_13 e
example : tests check_c9f8eb2faa87_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第三十九条（节选）　推行二次供水设施设计、建设、改造、管理、维护专业化的具体办法由人民政府制定。
明示承办与办理环节
-/
def check_6b8c23510926_39 : Rule :=
  ⟨"推行二次供水设施设计、建设、改造、管理、维护专业化的具体办法", false, .government, "人民政府", .drafting, "制定"⟩
theorem rule_6b8c23510926_39 (e : Evidence) :
    review check_6b8c23510926_39 e = .matched ↔ confirmed check_6b8c23510926_39 e :=
  matched_iff check_6b8c23510926_39 e
example : tests check_6b8c23510926_39 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a11527982298
原文节选
第十三条（节选）　市、县（市）园林部门应当对符合国土空间规划、生态服务功能突出、具有长期保护价值的城市绿地，提出永久性绿地划定方案，由自然资源和规划部门审核土地性质、确定四至边界，
明示承办与办理环节
-/
def check_0e413a032353_13 : Rule :=
  ⟨"市、县（市）园林部门应当对符合国土空间规划、生态服务功能突出、具有长期保护价值的城市绿地，提出永久性绿地划定方案，", false, .department, "自然资源和规划部门", .approval, "审核土地性质、确定四至边界"⟩
theorem rule_0e413a032353_13 (e : Evidence) :
    review check_0e413a032353_13 e = .matched ↔ confirmed check_0e413a032353_13 e :=
  matched_iff check_0e413a032353_13 e
example : tests check_0e413a032353_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .matched, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市城市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961861cf5437bb
原文节选
第七条（节选）　市政工程设施建设的设计、施工，应当由具备相应资质等级的单位承担。
明示承办与办理环节
-/
def check_58a254635a00_7 : Rule :=
  ⟨"市政工程设施建设的设计、施工，应当", false, .unit, "具备相应资质等级的单位", .operation, "承担"⟩
theorem rule_58a254635a00_7 (e : Evidence) :
    review check_58a254635a00_7 e = .matched ↔ confirmed check_58a254635a00_7 e :=
  matched_iff check_58a254635a00_7 e
example : tests check_58a254635a00_7 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第三十一条（节选）　对不符合国家、省、市城市容貌标准和环境卫生标准的建（构）筑物或者设施，由城市管理综合行政执法部门责令有关单位和个人限期改造或者拆除；
明示承办与办理环节
-/
def check_9a37abb5fb9a_31 : Rule :=
  ⟨"对不符合国家、省、市城市容貌标准和环境卫生标准的建（构）筑物或者设施，", false, .department, "城市管理综合行政执法部门", .order, "责令有关单位和个人限期改造或者拆除"⟩
theorem rule_9a37abb5fb9a_31 (e : Evidence) :
    review check_9a37abb5fb9a_31 e = .matched ↔ confirmed check_9a37abb5fb9a_31 e :=
  matched_iff check_9a37abb5fb9a_31 e
example : tests check_9a37abb5fb9a_31 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第三十三条（节选）　用人单位工会委员会的专职工作人员的工资、奖励、补贴由所在单位支付。
明示承办与办理环节
-/
def check_43637c5b48e4_33 : Rule :=
  ⟨"用人单位工会委员会的专职工作人员的工资、奖励、补贴", false, .unit, "所在单位", .response, "支付"⟩
theorem rule_43637c5b48e4_33 (e : Evidence) :
    review check_43637c5b48e4_33 e = .matched ↔ confirmed check_43637c5b48e4_33 e :=
  matched_iff check_43637c5b48e4_33 e
example : tests check_43637c5b48e4_33 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第十五条（节选）　暂时实行土葬的区域，由县（市）人民政府提出方案，
明示承办与办理环节
-/
def check_dca72305f2b7_15 : Rule :=
  ⟨"暂时实行土葬的区域，", false, .government, "县（市）人民政府", .drafting, "提出方案"⟩
theorem rule_dca72305f2b7_15 (e : Evidence) :
    review check_dca72305f2b7_15 e = .matched ↔ confirmed check_dca72305f2b7_15 e :=
  matched_iff check_dca72305f2b7_15 e
example : tests check_dca72305f2b7_15 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《石家庄市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c36393805
原文节选
第三十条（节选）　违反第二十一条规定，擅自建立骨灰堂和公墓的，由土地管理部门责令恢复地貌，
明示承办与办理环节
-/
def check_dca72305f2b7_30 : Rule :=
  ⟨"违反第二十一条规定，擅自建立骨灰堂和公墓的，", false, .department, "土地管理部门", .order, "责令恢复地貌"⟩
theorem rule_dca72305f2b7_30 (e : Evidence) :
    review check_dca72305f2b7_30 e = .matched ↔ confirmed check_dca72305f2b7_30 e :=
  matched_iff check_dca72305f2b7_30 e
example : tests check_dca72305f2b7_30 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
