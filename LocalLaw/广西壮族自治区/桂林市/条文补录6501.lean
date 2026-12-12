import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第十七条（节选）　限制养犬区内养犬应当缴纳养犬管理服务费，具体办法由市人民政府另行制定并公布实施。
明示承办与办理环节
-/
def check_01e2342ef382_17 : Rule :=
  ⟨"限制养犬区内养犬应当缴纳养犬管理服务费，具体办法", false, .government, "市人民政府", .drafting, "另行制定并公布实施"⟩
theorem rule_01e2342ef382_17 (e : Evidence) :
    review check_01e2342ef382_17 e = .matched ↔ confirmed check_01e2342ef382_17 e :=
  matched_iff check_01e2342ef382_17 e
example : tests check_01e2342ef382_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十八条（节选）　违反本条例第十条第二款规定，破坏或者擅自移动喀斯特景观资源保护界碑、标志和其他保护设施的，在桂林喀斯特世界自然遗产地内的由桂林喀斯特世界自然遗产地管理机构责令恢复原状或者采取其他补救措施，
明示承办与办理环节
-/
def check_1b515a7a18f3_28 : Rule :=
  ⟨"违反本条例第十条第二款规定，破坏或者擅自移动喀斯特景观资源保护界碑、标志和其他保护设施的，在桂林喀斯特世界自然遗产地内的", false, .agency, "桂林喀斯特世界自然遗产地管理机构", .order, "责令恢复原状或者采取其他补救措施"⟩
theorem rule_1b515a7a18f3_28 (e : Evidence) :
    review check_1b515a7a18f3_28 e = .matched ↔ confirmed check_1b515a7a18f3_28 e :=
  matched_iff check_1b515a7a18f3_28 e
example : tests check_1b515a7a18f3_28 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第五十条（节选）　报请自治区人民代表大会常务委员会批准的地方性法规，如有特殊原因需要撤回的，由主任会议决定，
明示承办与办理环节
-/
def check_fdd75db03942_50 : Rule :=
  ⟨"报请自治区人民代表大会常务委员会批准的地方性法规，如有特殊原因需要撤回的，", false, .meeting, "主任会议", .decision, "决定"⟩
theorem rule_fdd75db03942_50 (e : Evidence) :
    review check_fdd75db03942_50 e = .matched ↔ confirmed check_fdd75db03942_50 e :=
  matched_iff check_fdd75db03942_50 e
example : tests check_fdd75db03942_50 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第二十二条（节选）　建设单位或者个人违反本条例第十条规定，擅自挖掘地下空间，由县级以上地方人民政府城乡规划主管部门责令停止建设；
明示承办与办理环节
-/
def check_086cb1fe16be_22 : Rule :=
  ⟨"建设单位或者个人违反本条例第十条规定，擅自挖掘地下空间，", false, .department, "县级以上地方人民政府城乡规划主管部门", .order, "责令停止建设"⟩
theorem rule_086cb1fe16be_22 (e : Evidence) :
    review check_086cb1fe16be_22 e = .matched ↔ confirmed check_086cb1fe16be_22 e :=
  matched_iff check_086cb1fe16be_22 e
example : tests check_086cb1fe16be_22 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第四十八条（节选）　违反本条例第二十三条第二款规定，对存在安全隐患、过期的户外广告设施不及时拆除，对陈旧、污损、残缺和灯光显示不全等影响市容的户外广告设施不及时修复的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，
明示承办与办理环节
-/
def check_ce749d8b58c7_48 : Rule :=
  ⟨"违反本条例第二十三条第二款规定，对存在安全隐患、过期的户外广告设施不及时拆除，对陈旧、污损、残缺和灯光显示不全等影响市容的户外广告设施不及时修复的，", false, .department, "市容环境卫生行政主管部门", .order, "责令其限期清理、拆除或者采取其他补救措施"⟩
theorem rule_ce749d8b58c7_48 (e : Evidence) :
    review check_ce749d8b58c7_48 e = .matched ↔ confirmed check_ce749d8b58c7_48 e :=
  matched_iff check_ce749d8b58c7_48 e
example : tests check_ce749d8b58c7_48 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638aad0ce04bde
原文节选
第四十九条（节选）　违反本条例第二十四条第二款规定,在建（构）筑物以及建筑用地地界线范围内设置招牌改变或者影响建筑物立面风貌的，由市容环境卫生行政主管部门责令其限期清理、拆除或者采取其他补救措施，
明示承办与办理环节
-/
def check_ce749d8b58c7_49 : Rule :=
  ⟨"违反本条例第二十四条第二款规定,在建（构）筑物以及建筑用地地界线范围内设置招牌改变或者影响建筑物立面风貌的，", false, .department, "市容环境卫生行政主管部门", .order, "责令其限期清理、拆除或者采取其他补救措施"⟩
theorem rule_ce749d8b58c7_49 (e : Evidence) :
    review check_ce749d8b58c7_49 e = .matched ↔ confirmed check_ce749d8b58c7_49 e :=
  matched_iff check_ce749d8b58c7_49 e
example : tests check_ce749d8b58c7_49 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第十八条（节选）　石刻修复、修缮、抢险加固等文物保护工程，应当遵循不改变石刻原状的原则，由具备相应文物保护工程资质的单位制定保护工程方案，
明示承办与办理环节
-/
def check_3054a57c1cae_18 : Rule :=
  ⟨"石刻修复、修缮、抢险加固等文物保护工程，应当遵循不改变石刻原状的原则，", false, .unit, "具备相应文物保护工程资质的单位", .drafting, "制定保护工程方案"⟩
theorem rule_3054a57c1cae_18 (e : Evidence) :
    review check_3054a57c1cae_18 e = .matched ↔ confirmed check_3054a57c1cae_18 e :=
  matched_iff check_3054a57c1cae_18 e
example : tests check_3054a57c1cae_18 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
