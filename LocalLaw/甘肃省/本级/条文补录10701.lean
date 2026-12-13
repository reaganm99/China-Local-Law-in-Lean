import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第五十八条（节选）　县级以上人民政府从土地出让收益中，按规定比例计提的教育资金，应当用于学校建设。
主语或事项与履行记录
-/
def check_94d3dd12bdde_58 : Rule :=
  ⟨"县级以上人民政府从土地出让收益中，按规定比例计提的教育资金，", .subject, "应当用于学校建设"⟩
theorem rule_94d3dd12bdde_58 (e : Evidence) :
    review check_94d3dd12bdde_58 e = .supports ↔ e.scope check_94d3dd12bdde_58.lead = .yes ∧
      e.subject check_94d3dd12bdde_58.lead = .yes ∧ frameMatches check_94d3dd12bdde_58 e = .yes ∧ e.excepted = .no ∧
      found check_94d3dd12bdde_58 e true = true ∧ found check_94d3dd12bdde_58 e false = false :=
  support_iff check_94d3dd12bdde_58 e
example : tests check_94d3dd12bdde_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第五十九条（节选）　特殊教育学校（班）、随班就读残疾学生人均公用经费标准应当高于普通学校学生人均公用经费标准，并落实国家有关要求。
主语或事项与履行记录
-/
def check_94d3dd12bdde_59 : Rule :=
  ⟨"特殊教育学校（班）、随班就读残疾学生人均公用经费标准", .subject, "应当高于普通学校学生人均公用经费标准，并落实国家有关要求"⟩
theorem rule_94d3dd12bdde_59 (e : Evidence) :
    review check_94d3dd12bdde_59 e = .supports ↔ e.scope check_94d3dd12bdde_59.lead = .yes ∧
      e.subject check_94d3dd12bdde_59.lead = .yes ∧ frameMatches check_94d3dd12bdde_59 e = .yes ∧ e.excepted = .no ∧
      found check_94d3dd12bdde_59 e true = true ∧ found check_94d3dd12bdde_59 e false = false :=
  support_iff check_94d3dd12bdde_59 e
example : tests check_94d3dd12bdde_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0add53f9112a
原文节选
第五十八条（节选）　代表在省人民代表大会各种会议上发言，应当围绕会议确定的议题进行。
主语或事项与履行记录
-/
def check_12b985e4e692_58 : Rule :=
  ⟨"代表在省人民代表大会各种会议上发言，", .subject, "应当围绕会议确定的议题进行"⟩
theorem rule_12b985e4e692_58 (e : Evidence) :
    review check_12b985e4e692_58 e = .supports ↔ e.scope check_12b985e4e692_58.lead = .yes ∧
      e.subject check_12b985e4e692_58.lead = .yes ∧ frameMatches check_12b985e4e692_58 e = .yes ∧ e.excepted = .no ∧
      found check_12b985e4e692_58 e true = true ∧ found check_12b985e4e692_58 e false = false :=
  support_iff check_12b985e4e692_58 e
example : tests check_12b985e4e692_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省公众参与制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184646c52455b71
原文节选
第十三条（节选）　制定地方性法规应当注重发挥立法研究咨询基地、立法顾问智库作用和专业优势，发挥基层立法联系点联系基层人民群众的作用，为地方立法提供智力支持和咨询服务。
主语或事项与履行记录
-/
def check_cd1a8c50214a_13 : Rule :=
  ⟨"制定地方性法规", .subject, "应当注重发挥立法研究咨询基地、立法顾问智库作用和专业优势，发挥基层立法联系点联系基层人民群众的作用，为地方立法提供智力支持和咨询服务"⟩
theorem rule_cd1a8c50214a_13 (e : Evidence) :
    review check_cd1a8c50214a_13 e = .supports ↔ e.scope check_cd1a8c50214a_13.lead = .yes ∧
      e.subject check_cd1a8c50214a_13.lead = .yes ∧ frameMatches check_cd1a8c50214a_13 e = .yes ∧ e.excepted = .no ∧
      found check_cd1a8c50214a_13 e true = true ∧ found check_cd1a8c50214a_13 e false = false :=
  support_iff check_cd1a8c50214a_13 e
example : tests check_cd1a8c50214a_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三条（节选）　公共图书馆应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，传承中华优秀传统文化，继承发扬革命文化，发展社会主义先进文化。
主语或事项与履行记录
-/
def check_096982c4a34c_3 : Rule :=
  ⟨"公共图书馆", .subject, "应当坚持社会主义先进文化前进方向，坚持以人民为中心，坚持以社会主义核心价值观为引领，传承中华优秀传统文化，继承发扬革命文化，发展社会主义先进文化"⟩
theorem rule_096982c4a34c_3 (e : Evidence) :
    review check_096982c4a34c_3 e = .supports ↔ e.scope check_096982c4a34c_3.lead = .yes ∧
      e.subject check_096982c4a34c_3.lead = .yes ∧ frameMatches check_096982c4a34c_3 e = .yes ∧ e.excepted = .no ∧
      found check_096982c4a34c_3 e true = true ∧ found check_096982c4a34c_3 e false = false :=
  support_iff check_096982c4a34c_3 e
example : tests check_096982c4a34c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省单用途预付消费卡管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b250c5ee56b2
原文节选
第十八条（节选）　消费者在购买使用单用途预付消费卡时应当理性消费，注意防范风险，维护自身合法权益。
办理场合与履行记录
-/
def check_15dd48d27e6a_18 : Rule :=
  ⟨"消费者在购买使用单用途预付消费卡时", .event, "应当理性消费，注意防范风险，维护自身合法权益"⟩
theorem rule_15dd48d27e6a_18 (e : Evidence) :
    review check_15dd48d27e6a_18 e = .supports ↔ e.scope check_15dd48d27e6a_18.lead = .yes ∧
      e.subject check_15dd48d27e6a_18.lead = .yes ∧ frameMatches check_15dd48d27e6a_18 e = .yes ∧ e.excepted = .no ∧
      found check_15dd48d27e6a_18 e true = true ∧ found check_15dd48d27e6a_18 e false = false :=
  support_iff check_15dd48d27e6a_18 e
example : tests check_15dd48d27e6a_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《甘肃省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f0c184f6c
原文节选
第十三条（节选）　国有、集体及其控股企业和事业单位实行厂务公开的情况，应当作为领导班子和领导人员奖惩任免的重要依据。
主语或事项与履行记录
-/
def check_f0ab8200a442_13 : Rule :=
  ⟨"国有、集体及其控股企业和事业单位实行厂务公开的情况，", .subject, "应当作为领导班子和领导人员奖惩任免的重要依据"⟩
theorem rule_f0ab8200a442_13 (e : Evidence) :
    review check_f0ab8200a442_13 e = .supports ↔ e.scope check_f0ab8200a442_13.lead = .yes ∧
      e.subject check_f0ab8200a442_13.lead = .yes ∧ frameMatches check_f0ab8200a442_13 e = .yes ∧ e.excepted = .no ∧
      found check_f0ab8200a442_13 e true = true ∧ found check_f0ab8200a442_13 e false = false :=
  support_iff check_f0ab8200a442_13 e
example : tests check_f0ab8200a442_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019058bb63c6406c
原文节选
第四条（节选）　家庭应当树立优良家风，弘扬家庭美德，重视家庭文明建设。
主语或事项与履行记录
-/
def check_861fa29a8974_4 : Rule :=
  ⟨"家庭", .subject, "应当树立优良家风，弘扬家庭美德，重视家庭文明建设"⟩
theorem rule_861fa29a8974_4 (e : Evidence) :
    review check_861fa29a8974_4 e = .supports ↔ e.scope check_861fa29a8974_4.lead = .yes ∧
      e.subject check_861fa29a8974_4.lead = .yes ∧ frameMatches check_861fa29a8974_4 e = .yes ∧ e.excepted = .no ∧
      found check_861fa29a8974_4 e true = true ∧ found check_861fa29a8974_4 e false = false :=
  support_iff check_861fa29a8974_4 e
example : tests check_861fa29a8974_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第三十二条（节选）　省人民政府有关部门起草的法规案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，省人民政府在提出法规案前应当负责做好协调工作。
前件与履行记录
-/
def check_32091514bb1a_32 : Rule :=
  ⟨"省人民政府有关部门起草的法规案中涉及两个以上部门行政管理权限或者其他重大问题有分歧意见的，省人民政府在提出法规案前", .condition, "应当负责做好协调工作"⟩
theorem rule_32091514bb1a_32 (e : Evidence) :
    review check_32091514bb1a_32 e = .supports ↔ e.scope check_32091514bb1a_32.lead = .yes ∧
      e.subject check_32091514bb1a_32.lead = .yes ∧ frameMatches check_32091514bb1a_32 e = .yes ∧ e.excepted = .no ∧
      found check_32091514bb1a_32 e true = true ∧ found check_32091514bb1a_32 e false = false :=
  support_iff check_32091514bb1a_32 e
example : tests check_32091514bb1a_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第四十二条（节选）　列入省人民代表大会或者常务委员会会议议程的法规案，对其中规范内容较复杂或者专业性比较强的，经代表大会主席团或者常务委员会主任会议决定，代表大会秘书处或者常务委员会有关工作机构应当组织起草单位、相关单位在联团（组）会议或者分团（组）会议上，对法规案进行解读。
前件与履行记录
-/
def check_32091514bb1a_42 : Rule :=
  ⟨"列入省人民代表大会或者常务委员会会议议程的法规案，对其中规范内容较复杂或者专业性比较强的，经代表大会主席团或者常务委员会主任会议决定，代表大会秘书处或者常务委员会有关工作机构", .condition, "应当组织起草单位、相关单位在联团（组）会议或者分团（组）会议上，对法规案进行解读"⟩
theorem rule_32091514bb1a_42 (e : Evidence) :
    review check_32091514bb1a_42 e = .supports ↔ e.scope check_32091514bb1a_42.lead = .yes ∧
      e.subject check_32091514bb1a_42.lead = .yes ∧ frameMatches check_32091514bb1a_42 e = .yes ∧ e.excepted = .no ∧
      found check_32091514bb1a_42 e true = true ∧ found check_32091514bb1a_42 e false = false :=
  support_iff check_32091514bb1a_42 e
example : tests check_32091514bb1a_42 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第十八条（节选）　宗教院校变更校址、校名、隶属关系、改变校舍规模、培养目标、学制、办学规模、招生对象、招生范围等以及合并、分设和终止，应当按照本条例第十四条规定的程序办理。
主语或事项与履行记录
-/
def check_4bc68c1b298e_18 : Rule :=
  ⟨"宗教院校变更校址、校名、隶属关系、改变校舍规模、培养目标、学制、办学规模、招生对象、招生范围等以及合并、分设和终止，", .subject, "应当按照本条例第十四条规定的程序办理"⟩
theorem rule_4bc68c1b298e_18 (e : Evidence) :
    review check_4bc68c1b298e_18 e = .supports ↔ e.scope check_4bc68c1b298e_18.lead = .yes ∧
      e.subject check_4bc68c1b298e_18.lead = .yes ∧ frameMatches check_4bc68c1b298e_18 e = .yes ∧ e.excepted = .no ∧
      found check_4bc68c1b298e_18 e true = true ∧ found check_4bc68c1b298e_18 e false = false :=
  support_iff check_4bc68c1b298e_18 e
example : tests check_4bc68c1b298e_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十五条（节选）　农村小学应当创造条件附设一年制学前班，为学龄前儿童接受义务教育做好准备。
主语或事项与履行记录
-/
def check_8ea3a0226edc_25 : Rule :=
  ⟨"农村小学", .subject, "应当创造条件附设一年制学前班，为学龄前儿童接受义务教育做好准备"⟩
theorem rule_8ea3a0226edc_25 (e : Evidence) :
    review check_8ea3a0226edc_25 e = .supports ↔ e.scope check_8ea3a0226edc_25.lead = .yes ∧
      e.subject check_8ea3a0226edc_25.lead = .yes ∧ frameMatches check_8ea3a0226edc_25 e = .yes ∧ e.excepted = .no ∧
      found check_8ea3a0226edc_25 e true = true ∧ found check_8ea3a0226edc_25 e false = false :=
  support_iff check_8ea3a0226edc_25 e
example : tests check_8ea3a0226edc_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d106b1c4a
原文节选
第二十条（节选）　人员掩蔽工程的出入口应当设置明显标识。
主语或事项与履行记录
-/
def check_02d3bc83e797_20 : Rule :=
  ⟨"人员掩蔽工程的出入口", .subject, "应当设置明显标识"⟩
theorem rule_02d3bc83e797_20 (e : Evidence) :
    review check_02d3bc83e797_20 e = .supports ↔ e.scope check_02d3bc83e797_20.lead = .yes ∧
      e.subject check_02d3bc83e797_20.lead = .yes ∧ frameMatches check_02d3bc83e797_20 e = .yes ∧ e.excepted = .no ∧
      found check_02d3bc83e797_20 e true = true ∧ found check_02d3bc83e797_20 e false = false :=
  support_iff check_02d3bc83e797_20 e
example : tests check_02d3bc83e797_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四条（节选）　常务委员会行使监督职权，应当围绕国家和本省工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，提升人民群众参与感、获得感，提升省域治理法治化水平。
主语或事项与履行记录
-/
def check_e774851a4655_4 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当围绕国家和本省工作大局，以经济建设为中心，坚持改革开放，贯彻新发展理念，推动高质量发展，提升人民群众参与感、获得感，提升省域治理法治化水平"⟩
theorem rule_e774851a4655_4 (e : Evidence) :
    review check_e774851a4655_4 e = .supports ↔ e.scope check_e774851a4655_4.lead = .yes ∧
      e.subject check_e774851a4655_4.lead = .yes ∧ frameMatches check_e774851a4655_4 e = .yes ∧ e.excepted = .no ∧
      found check_e774851a4655_4 e true = true ∧ found check_e774851a4655_4 e false = false :=
  support_iff check_e774851a4655_4 e
example : tests check_e774851a4655_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第五条（节选）　常务委员会行使监督职权，应当丰富和发展全过程人民民主甘肃人大实践，通过代表之家、代表联络站、基层立法联系点等民主平台载体，开展代表活动，密切同人民群众的联系，扩大代表和人民群众对监督工作的参与，充分发挥代表作用。
主语或事项与履行记录
-/
def check_e774851a4655_5 : Rule :=
  ⟨"常务委员会行使监督职权，", .subject, "应当丰富和发展全过程人民民主甘肃人大实践，通过代表之家、代表联络站、基层立法联系点等民主平台载体，开展代表活动，密切同人民群众的联系，扩大代表和人民群众对监督工作的参与，充分发挥代表作用"⟩
theorem rule_e774851a4655_5 (e : Evidence) :
    review check_e774851a4655_5 e = .supports ↔ e.scope check_e774851a4655_5.lead = .yes ∧
      e.subject check_e774851a4655_5.lead = .yes ∧ frameMatches check_e774851a4655_5 e = .yes ∧ e.excepted = .no ∧
      found check_e774851a4655_5 e true = true ∧ found check_e774851a4655_5 e false = false :=
  support_iff check_e774851a4655_5 e
example : tests check_e774851a4655_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b503e576e5583
原文节选
第四十九条（节选）　列入常务委员会会议审议的执法检查报告，相关部门、机关或者单位的负责人应当到会听取意见、回答询问。
主语或事项与履行记录
-/
def check_e774851a4655_49 : Rule :=
  ⟨"列入常务委员会会议审议的执法检查报告，相关部门、机关或者单位的负责人", .subject, "应当到会听取意见、回答询问"⟩
theorem rule_e774851a4655_49 (e : Evidence) :
    review check_e774851a4655_49 e = .supports ↔ e.scope check_e774851a4655_49.lead = .yes ∧
      e.subject check_e774851a4655_49.lead = .yes ∧ frameMatches check_e774851a4655_49 e = .yes ∧ e.excepted = .no ∧
      found check_e774851a4655_49 e true = true ∧ found check_e774851a4655_49 e false = false :=
  support_iff check_e774851a4655_49 e
example : tests check_e774851a4655_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第七条（节选）　编制国土空间规划应当坚持生态优先，绿色、可持续发展，落实发展规划提出的国土空间保护开发要求，科学有序统筹安排农业、生态、城镇等功能空间，划定落实永久基本农田、生态保护红线、城镇开发边界等控制线，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率。
主语或事项与履行记录
-/
def check_b31370d62281_7 : Rule :=
  ⟨"编制国土空间规划", .subject, "应当坚持生态优先，绿色、可持续发展，落实发展规划提出的国土空间保护开发要求，科学有序统筹安排农业、生态、城镇等功能空间，划定落实永久基本农田、生态保护红线、城镇开发边界等控制线，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率"⟩
theorem rule_b31370d62281_7 (e : Evidence) :
    review check_b31370d62281_7 e = .supports ↔ e.scope check_b31370d62281_7.lead = .yes ∧
      e.subject check_b31370d62281_7.lead = .yes ∧ frameMatches check_b31370d62281_7 e = .yes ∧ e.excepted = .no ∧
      found check_b31370d62281_7 e true = true ∧ found check_b31370d62281_7 e false = false :=
  support_iff check_b31370d62281_7 e
set_option maxRecDepth 4096 in
example : tests check_b31370d62281_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第二十三条（节选）　嘉峪关市同时履行本办法规定的应当由县（市、区）履行的职责。
主语或事项与履行记录
-/
def check_2a0cb65e55dd_23 : Rule :=
  ⟨"嘉峪关市同时履行本办法规定的", .subject, "应当由县（市、区）履行的职责"⟩
theorem rule_2a0cb65e55dd_23 (e : Evidence) :
    review check_2a0cb65e55dd_23 e = .supports ↔ e.scope check_2a0cb65e55dd_23.lead = .yes ∧
      e.subject check_2a0cb65e55dd_23.lead = .yes ∧ frameMatches check_2a0cb65e55dd_23 e = .yes ∧ e.excepted = .no ∧
      found check_2a0cb65e55dd_23 e true = true ∧ found check_2a0cb65e55dd_23 e false = false :=
  support_iff check_2a0cb65e55dd_23 e
example : tests check_2a0cb65e55dd_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第三条（节选）　同华侨、归侨有5年以上扶养关系的其他亲属，经公证机关出具扶养公证，应当认定其侨眷身份。
主语或事项与履行记录
-/
def check_0bada2df6129_3 : Rule :=
  ⟨"同华侨、归侨有5年以上扶养关系的其他亲属，经公证机关出具扶养公证，", .subject, "应当认定其侨眷身份"⟩
theorem rule_0bada2df6129_3 (e : Evidence) :
    review check_0bada2df6129_3 e = .supports ↔ e.scope check_0bada2df6129_3.lead = .yes ∧
      e.subject check_0bada2df6129_3.lead = .yes ∧ frameMatches check_0bada2df6129_3 e = .yes ∧ e.excepted = .no ∧
      found check_0bada2df6129_3 e true = true ∧ found check_0bada2df6129_3 e false = false :=
  support_iff check_0bada2df6129_3 e
example : tests check_0bada2df6129_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d8d772be1
原文节选
第七条（节选）　省人民代表大会和归侨、侨眷人数较多的市（州）、县（市、区）、乡（镇）人民代表大会，应当有适当名额的归侨和侨眷代表。
主语或事项与履行记录
-/
def check_0bada2df6129_7 : Rule :=
  ⟨"省人民代表大会和归侨、侨眷人数较多的市（州）、县（市、区）、乡（镇）人民代表大会，", .subject, "应当有适当名额的归侨和侨眷代表"⟩
theorem rule_0bada2df6129_7 (e : Evidence) :
    review check_0bada2df6129_7 e = .supports ↔ e.scope check_0bada2df6129_7.lead = .yes ∧
      e.subject check_0bada2df6129_7.lead = .yes ∧ frameMatches check_0bada2df6129_7 e = .yes ∧ e.excepted = .no ∧
      found check_0bada2df6129_7 e true = true ∧ found check_0bada2df6129_7 e false = false :=
  support_iff check_0bada2df6129_7 e
example : tests check_0bada2df6129_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dccb8f6b0396c
原文节选
第二十四条（节选）　嘉峪关市同时履行本办法规定的应当由县（市、区）履行的职责。
主语或事项与履行记录
-/
def check_1363eea8ec3d_24 : Rule :=
  ⟨"嘉峪关市同时履行本办法规定的", .subject, "应当由县（市、区）履行的职责"⟩
theorem rule_1363eea8ec3d_24 (e : Evidence) :
    review check_1363eea8ec3d_24 e = .supports ↔ e.scope check_1363eea8ec3d_24.lead = .yes ∧
      e.subject check_1363eea8ec3d_24.lead = .yes ∧ frameMatches check_1363eea8ec3d_24 e = .yes ∧ e.excepted = .no ∧
      found check_1363eea8ec3d_24 e true = true ∧ found check_1363eea8ec3d_24 e false = false :=
  support_iff check_1363eea8ec3d_24 e
example : tests check_1363eea8ec3d_24 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第十九条（节选）　县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应建立矛盾纠纷排查调处制度，对可能引发社会安全事件的矛盾纠纷，应当采取措施及时予以化解。
主语或事项与履行记录
-/
def check_3d2631f4608e_19 : Rule :=
  ⟨"县级以上人民政府及其有关部门、乡镇人民政府、街道办事处、居民委员会、村民委员会应建立矛盾纠纷排查调处制度，对可能引发社会安全事件的矛盾纠纷，", .subject, "应当采取措施及时予以化解"⟩
theorem rule_3d2631f4608e_19 (e : Evidence) :
    review check_3d2631f4608e_19 e = .supports ↔ e.scope check_3d2631f4608e_19.lead = .yes ∧
      e.subject check_3d2631f4608e_19.lead = .yes ∧ frameMatches check_3d2631f4608e_19 e = .yes ∧ e.excepted = .no ∧
      found check_3d2631f4608e_19 e true = true ∧ found check_3d2631f4608e_19 e false = false :=
  support_iff check_3d2631f4608e_19 e
example : tests check_3d2631f4608e_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省实施《集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f99c143a58
原文节选
第六条（节选）　举行集会、游行、示威，必须有负责人。
主语或事项与履行记录
-/
def check_2076942d25df_6 : Rule :=
  ⟨"举行集会、游行、示威，", .subject, "必须有负责人"⟩
theorem rule_2076942d25df_6 (e : Evidence) :
    review check_2076942d25df_6 e = .supports ↔ e.scope check_2076942d25df_6.lead = .yes ∧
      e.subject check_2076942d25df_6.lead = .yes ∧ frameMatches check_2076942d25df_6 e = .yes ∧ e.excepted = .no ∧
      found check_2076942d25df_6 e true = true ∧ found check_2076942d25df_6 e false = false :=
  support_iff check_2076942d25df_6 e
example : tests check_2076942d25df_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第四十八条（节选）　嘉峪关市在居民委员会选举中，同时履行本办法规定的应当由县（市、区）履行的职责。
主语或事项与履行记录
-/
def check_844369fb9bf6_48 : Rule :=
  ⟨"嘉峪关市在居民委员会选举中，同时履行本办法规定的", .subject, "应当由县（市、区）履行的职责"⟩
theorem rule_844369fb9bf6_48 (e : Evidence) :
    review check_844369fb9bf6_48 e = .supports ↔ e.scope check_844369fb9bf6_48.lead = .yes ∧
      e.subject check_844369fb9bf6_48.lead = .yes ∧ frameMatches check_844369fb9bf6_48 e = .yes ∧ e.excepted = .no ∧
      found check_844369fb9bf6_48 e true = true ∧ found check_844369fb9bf6_48 e false = false :=
  support_iff check_844369fb9bf6_48 e
example : tests check_844369fb9bf6_48 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167edb805ee4a49
原文节选
第三条（节选）　广告应当真实、合法，以健康的表现形式表达广告内容，符合社会主义核心价值观、社会主义精神文明建设和弘扬中华民族优秀传统文化的要求。
主语或事项与履行记录
-/
def check_78669e779933_3 : Rule :=
  ⟨"广告", .subject, "应当真实、合法，以健康的表现形式表达广告内容，符合社会主义核心价值观、社会主义精神文明建设和弘扬中华民族优秀传统文化的要求"⟩
theorem rule_78669e779933_3 (e : Evidence) :
    review check_78669e779933_3 e = .supports ↔ e.scope check_78669e779933_3.lead = .yes ∧
      e.subject check_78669e779933_3.lead = .yes ∧ frameMatches check_78669e779933_3 e = .yes ∧ e.excepted = .no ∧
      found check_78669e779933_3 e true = true ∧ found check_78669e779933_3 e false = false :=
  support_iff check_78669e779933_3 e
example : tests check_78669e779933_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737fa3e84f0eeb
原文节选
第九条（节选）　依法招标的建筑工程项目，应当进入公共资源交易平台公开交易，承包单位通过投标承包工程。
主语或事项与履行记录
-/
def check_29f5b95a65f5_9 : Rule :=
  ⟨"依法招标的建筑工程项目，", .subject, "应当进入公共资源交易平台公开交易，承包单位通过投标承包工程"⟩
theorem rule_29f5b95a65f5_9 (e : Evidence) :
    review check_29f5b95a65f5_9 e = .supports ↔ e.scope check_29f5b95a65f5_9.lead = .yes ∧
      e.subject check_29f5b95a65f5_9.lead = .yes ∧ frameMatches check_29f5b95a65f5_9 e = .yes ∧ e.excepted = .no ∧
      found check_29f5b95a65f5_9 e true = true ∧ found check_29f5b95a65f5_9 e false = false :=
  support_iff check_29f5b95a65f5_9 e
example : tests check_29f5b95a65f5_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第九条（节选）　建设工程勘察、设计单位对外发出和报审的勘察、设计成果文件及其变更，应当加盖省人民政府住房城乡建设行政主管部门统一制式的勘察、设计文件专用章。
主语或事项与履行记录
-/
def check_87475d177329_9 : Rule :=
  ⟨"建设工程勘察、设计单位对外发出和报审的勘察、设计成果文件及其变更，", .subject, "应当加盖省人民政府住房城乡建设行政主管部门统一制式的勘察、设计文件专用章"⟩
theorem rule_87475d177329_9 (e : Evidence) :
    review check_87475d177329_9 e = .supports ↔ e.scope check_87475d177329_9.lead = .yes ∧
      e.subject check_87475d177329_9.lead = .yes ∧ frameMatches check_87475d177329_9 e = .yes ∧ e.excepted = .no ∧
      found check_87475d177329_9 e true = true ∧ found check_87475d177329_9 e false = false :=
  support_iff check_87475d177329_9 e
example : tests check_87475d177329_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十八条（节选）　编制建设工程勘察文件，应当真实、准确，满足建设工程规划、选址、设计、岩土治理和施工的需要。
主语或事项与履行记录
-/
def check_87475d177329_18 : Rule :=
  ⟨"编制建设工程勘察文件，", .subject, "应当真实、准确，满足建设工程规划、选址、设计、岩土治理和施工的需要"⟩
theorem rule_87475d177329_18 (e : Evidence) :
    review check_87475d177329_18 e = .supports ↔ e.scope check_87475d177329_18.lead = .yes ∧
      e.subject check_87475d177329_18.lead = .yes ∧ frameMatches check_87475d177329_18 e = .yes ∧ e.excepted = .no ∧
      found check_87475d177329_18 e true = true ∧ found check_87475d177329_18 e false = false :=
  support_iff check_87475d177329_18 e
example : tests check_87475d177329_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省标准化条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0fec2fb09bc
原文节选
第九条（节选）　标准制定应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到安全上可行、技术上先进、经济上合理。
主语或事项与履行记录
-/
def check_b3cc62ac21d0_9 : Rule :=
  ⟨"标准制定", .subject, "应当有利于科学合理利用资源，推广科学技术成果，引导产业转型升级和模式创新，增强产品的安全性、通用性、可替换性，提高经济效益、社会效益、生态效益，做到安全上可行、技术上先进、经济上合理"⟩
theorem rule_b3cc62ac21d0_9 (e : Evidence) :
    review check_b3cc62ac21d0_9 e = .supports ↔ e.scope check_b3cc62ac21d0_9.lead = .yes ∧
      e.subject check_b3cc62ac21d0_9.lead = .yes ∧ frameMatches check_b3cc62ac21d0_9 e = .yes ∧ e.excepted = .no ∧
      found check_b3cc62ac21d0_9 e true = true ∧ found check_b3cc62ac21d0_9 e false = false :=
  support_iff check_b3cc62ac21d0_9 e
example : tests check_b3cc62ac21d0_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第三十二条（节选）　气象专用计量器具应当经具备相关资质的检定机构依法检定。
主语或事项与履行记录
-/
def check_5b1655f14cd9_32 : Rule :=
  ⟨"气象专用计量器具", .subject, "应当经具备相关资质的检定机构依法检定"⟩
theorem rule_5b1655f14cd9_32 (e : Evidence) :
    review check_5b1655f14cd9_32 e = .supports ↔ e.scope check_5b1655f14cd9_32.lead = .yes ∧
      e.subject check_5b1655f14cd9_32.lead = .yes ∧ frameMatches check_5b1655f14cd9_32 e = .yes ∧ e.excepted = .no ∧
      found check_5b1655f14cd9_32 e true = true ∧ found check_5b1655f14cd9_32 e false = false :=
  support_iff check_5b1655f14cd9_32 e
example : tests check_5b1655f14cd9_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十条（节选）　河道管理范围内的拦水、蓄水工程作业，应当按照调度方案运行，保证河道合理生态流量，保护河道生态环境，保障河道生态安全。
主语或事项与履行记录
-/
def check_e2029201b2bb_20 : Rule :=
  ⟨"河道管理范围内的拦水、蓄水工程作业，", .subject, "应当按照调度方案运行，保证河道合理生态流量，保护河道生态环境，保障河道生态安全"⟩
theorem rule_e2029201b2bb_20 (e : Evidence) :
    review check_e2029201b2bb_20 e = .supports ↔ e.scope check_e2029201b2bb_20.lead = .yes ∧
      e.subject check_e2029201b2bb_20.lead = .yes ∧ frameMatches check_e2029201b2bb_20 e = .yes ∧ e.excepted = .no ∧
      found check_e2029201b2bb_20 e true = true ∧ found check_e2029201b2bb_20 e false = false :=
  support_iff check_e2029201b2bb_20 e
example : tests check_e2029201b2bb_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第二十二条（节选）　在界河河道内修建取水、引水、排水、阻水、蓄水、排渣工程及河道整治工程，应当经毗邻各方协商一致，报上级水行政主管部门批准。
主语或事项与履行记录
-/
def check_e2029201b2bb_22 : Rule :=
  ⟨"在界河河道内修建取水、引水、排水、阻水、蓄水、排渣工程及河道整治工程，", .subject, "应当经毗邻各方协商一致，报上级水行政主管部门批准"⟩
theorem rule_e2029201b2bb_22 (e : Evidence) :
    review check_e2029201b2bb_22 e = .supports ↔ e.scope check_e2029201b2bb_22.lead = .yes ∧
      e.subject check_e2029201b2bb_22.lead = .yes ∧ frameMatches check_e2029201b2bb_22 e = .yes ∧ e.excepted = .no ∧
      found check_e2029201b2bb_22 e true = true ∧ found check_e2029201b2bb_22 e false = false :=
  support_iff check_e2029201b2bb_22 e
example : tests check_e2029201b2bb_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十三条（节选）　经营者提供少数民族特需商品或者服务，应当符合有关规定，尊重少数民族的风俗习惯。
主语或事项与履行记录
-/
def check_f0d85173c229_23 : Rule :=
  ⟨"经营者提供少数民族特需商品或者服务，", .subject, "应当符合有关规定，尊重少数民族的风俗习惯"⟩
theorem rule_f0d85173c229_23 (e : Evidence) :
    review check_f0d85173c229_23 e = .supports ↔ e.scope check_f0d85173c229_23.lead = .yes ∧
      e.subject check_f0d85173c229_23.lead = .yes ∧ frameMatches check_f0d85173c229_23 e = .yes ∧ e.excepted = .no ∧
      found check_f0d85173c229_23 e true = true ∧ found check_f0d85173c229_23 e false = false :=
  support_iff check_f0d85173c229_23 e
example : tests check_f0d85173c229_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省清真食品管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e6a084ece
原文节选
第六条（节选）　清真包装食品，应当由省或市（州、地）民族事务行政主管部门或其委托的伊斯兰教协会等组织监制，并在清真食品外包装上印制监制单位名称。
主语或事项与履行记录
-/
def check_feaacc421ac2_6 : Rule :=
  ⟨"清真包装食品，", .subject, "应当由省或市（州、地）民族事务行政主管部门或其委托的伊斯兰教协会等组织监制，并在清真食品外包装上印制监制单位名称"⟩
theorem rule_feaacc421ac2_6 (e : Evidence) :
    review check_feaacc421ac2_6 e = .supports ↔ e.scope check_feaacc421ac2_6.lead = .yes ∧
      e.subject check_feaacc421ac2_6.lead = .yes ∧ frameMatches check_feaacc421ac2_6 e = .yes ∧ e.excepted = .no ∧
      found check_feaacc421ac2_6 e true = true ∧ found check_feaacc421ac2_6 e false = false :=
  support_iff check_feaacc421ac2_6 e
example : tests check_feaacc421ac2_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第三十四条（节选）　严重失信行为的认定，应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行。
主语或事项与履行记录
-/
def check_8569de9331d4_34 : Rule :=
  ⟨"严重失信行为的认定，", .subject, "应当按照国家制定并公布的严重失信行为认定办法确定的条件、程序和标准进行"⟩
theorem rule_8569de9331d4_34 (e : Evidence) :
    review check_8569de9331d4_34 e = .supports ↔ e.scope check_8569de9331d4_34.lead = .yes ∧
      e.subject check_8569de9331d4_34.lead = .yes ∧ frameMatches check_8569de9331d4_34 e = .yes ∧ e.excepted = .no ∧
      found check_8569de9331d4_34 e true = true ∧ found check_8569de9331d4_34 e false = false :=
  support_iff check_8569de9331d4_34 e
example : tests check_8569de9331d4_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第三十五条（节选）　申请教育救助，应当向就读学校提出。
主语或事项与履行记录
-/
def check_341d47226214_35 : Rule :=
  ⟨"申请教育救助，", .subject, "应当向就读学校提出"⟩
theorem rule_341d47226214_35 (e : Evidence) :
    review check_341d47226214_35 e = .supports ↔ e.scope check_341d47226214_35.lead = .yes ∧
      e.subject check_341d47226214_35.lead = .yes ∧ frameMatches check_341d47226214_35 e = .yes ∧ e.excepted = .no ∧
      found check_341d47226214_35 e true = true ∧ found check_341d47226214_35 e false = false :=
  support_iff check_341d47226214_35 e
example : tests check_341d47226214_35 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十四条（节选）　申请就业救助，应当向住所地乡镇人民政府、街道办事处或者社区的公共就业服务机构提出，公共就业服务机构核实后予以登记，并免费提供就业岗位信息、职业介绍、职业指导等就业服务。
主语或事项与履行记录
-/
def check_341d47226214_44 : Rule :=
  ⟨"申请就业救助，", .subject, "应当向住所地乡镇人民政府、街道办事处或者社区的公共就业服务机构提出，公共就业服务机构核实后予以登记，并免费提供就业岗位信息、职业介绍、职业指导等就业服务"⟩
theorem rule_341d47226214_44 (e : Evidence) :
    review check_341d47226214_44 e = .supports ↔ e.scope check_341d47226214_44.lead = .yes ∧
      e.subject check_341d47226214_44.lead = .yes ∧ frameMatches check_341d47226214_44 e = .yes ∧ e.excepted = .no ∧
      found check_341d47226214_44 e true = true ∧ found check_341d47226214_44 e false = false :=
  support_iff check_341d47226214_44 e
example : tests check_341d47226214_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128615382206f
原文节选
第十九条（节选）　科协经费必须专款专用，依法接受审计和财政监督。
主语或事项与履行记录
-/
def check_084502eb7457_19 : Rule :=
  ⟨"科协经费", .subject, "必须专款专用，依法接受审计和财政监督"⟩
theorem rule_084502eb7457_19 (e : Evidence) :
    review check_084502eb7457_19 e = .supports ↔ e.scope check_084502eb7457_19.lead = .yes ∧
      e.subject check_084502eb7457_19.lead = .yes ∧ frameMatches check_084502eb7457_19 e = .yes ∧ e.excepted = .no ∧
      found check_084502eb7457_19 e true = true ∧ found check_084502eb7457_19 e false = false :=
  support_iff check_084502eb7457_19 e
example : tests check_084502eb7457_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第四条（节选）　科普工作应当注重群众性、社会性和经常性，因地制宜，根据不同对象的接受能力和需求，采取多种方式进行。
主语或事项与履行记录
-/
def check_2745e50a0608_4 : Rule :=
  ⟨"科普工作", .subject, "应当注重群众性、社会性和经常性，因地制宜，根据不同对象的接受能力和需求，采取多种方式进行"⟩
theorem rule_2745e50a0608_4 (e : Evidence) :
    review check_2745e50a0608_4 e = .supports ↔ e.scope check_2745e50a0608_4.lead = .yes ∧
      e.subject check_2745e50a0608_4.lead = .yes ∧ frameMatches check_2745e50a0608_4 e = .yes ∧ e.excepted = .no ∧
      found check_2745e50a0608_4 e true = true ∧ found check_2745e50a0608_4 e false = false :=
  support_iff check_2745e50a0608_4 e
example : tests check_2745e50a0608_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第十九条（节选）　报刊、广播、电视等新闻媒体应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告。
主语或事项与履行记录
-/
def check_2745e50a0608_19 : Rule :=
  ⟨"报刊、广播、电视等新闻媒体", .subject, "应当开设科普宣传专版、专栏和专题节目，制作、发布公益性科普广告"⟩
theorem rule_2745e50a0608_19 (e : Evidence) :
    review check_2745e50a0608_19 e = .supports ↔ e.scope check_2745e50a0608_19.lead = .yes ∧
      e.subject check_2745e50a0608_19.lead = .yes ∧ frameMatches check_2745e50a0608_19 e = .yes ∧ e.excepted = .no ∧
      found check_2745e50a0608_19 e true = true ∧ found check_2745e50a0608_19 e false = false :=
  support_iff check_2745e50a0608_19 e
example : tests check_2745e50a0608_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第五十八条（节选）　省人民政府制定科学技术发展规划，县级以上人民政府制定科学技术重大政策、确定科学技术重大项目以及与科学技术活动密切相关的重大项目，应当发挥智库作用，扩大公众参与，进行专业咨询和科学论证。
主语或事项与履行记录
-/
def check_f2dfcc3c08bb_58 : Rule :=
  ⟨"省人民政府制定科学技术发展规划，县级以上人民政府制定科学技术重大政策、确定科学技术重大项目以及与科学技术活动密切相关的重大项目，", .subject, "应当发挥智库作用，扩大公众参与，进行专业咨询和科学论证"⟩
theorem rule_f2dfcc3c08bb_58 (e : Evidence) :
    review check_f2dfcc3c08bb_58 e = .supports ↔ e.scope check_f2dfcc3c08bb_58.lead = .yes ∧
      e.subject check_f2dfcc3c08bb_58.lead = .yes ∧ frameMatches check_f2dfcc3c08bb_58 e = .yes ∧ e.excepted = .no ∧
      found check_f2dfcc3c08bb_58 e true = true ∧ found check_f2dfcc3c08bb_58 e false = false :=
  support_iff check_f2dfcc3c08bb_58 e
example : tests check_f2dfcc3c08bb_58 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第二十一条（节选）　红十字会的财产和其他合法权益受法律保护，红十字会的财产经费使用应当与其宗旨一致。
主语或事项与履行记录
-/
def check_1fd4b000f950_21 : Rule :=
  ⟨"红十字会的财产和其他合法权益受法律保护，红十字会的财产经费使用", .subject, "应当与其宗旨一致"⟩
theorem rule_1fd4b000f950_21 (e : Evidence) :
    review check_1fd4b000f950_21 e = .supports ↔ e.scope check_1fd4b000f950_21.lead = .yes ∧
      e.subject check_1fd4b000f950_21.lead = .yes ∧ frameMatches check_1fd4b000f950_21 e = .yes ∧ e.excepted = .no ∧
      found check_1fd4b000f950_21 e true = true ∧ found check_1fd4b000f950_21 e false = false :=
  support_iff check_1fd4b000f950_21 e
example : tests check_1fd4b000f950_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3ba07ca0dd0
原文节选
第十七条（节选）　对患病、残疾、失能（失智）等行动不便的老年人，政府有关机构应当提供上门服务。
主语或事项与履行记录
-/
def check_7f384622ee36_17 : Rule :=
  ⟨"对患病、残疾、失能（失智）等行动不便的老年人，政府有关机构", .subject, "应当提供上门服务"⟩
theorem rule_7f384622ee36_17 (e : Evidence) :
    review check_7f384622ee36_17 e = .supports ↔ e.scope check_7f384622ee36_17.lead = .yes ∧
      e.subject check_7f384622ee36_17.lead = .yes ∧ frameMatches check_7f384622ee36_17 e = .yes ∧ e.excepted = .no ∧
      found check_7f384622ee36_17 e true = true ∧ found check_7f384622ee36_17 e false = false :=
  support_iff check_7f384622ee36_17 e
example : tests check_7f384622ee36_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第十八条（节选）　职业教育专业教师每两年应当有两个月到企业或者生产服务一线参加实践活动。
主语或事项与履行记录
-/
def check_19d7ba6ff740_18 : Rule :=
  ⟨"职业教育专业教师每两年", .subject, "应当有两个月到企业或者生产服务一线参加实践活动"⟩
theorem rule_19d7ba6ff740_18 (e : Evidence) :
    review check_19d7ba6ff740_18 e = .supports ↔ e.scope check_19d7ba6ff740_18.lead = .yes ∧
      e.subject check_19d7ba6ff740_18.lead = .yes ∧ frameMatches check_19d7ba6ff740_18 e = .yes ∧ e.excepted = .no ∧
      found check_19d7ba6ff740_18 e true = true ∧ found check_19d7ba6ff740_18 e false = false :=
  support_iff check_19d7ba6ff740_18 e
example : tests check_19d7ba6ff740_18 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a10ddf9473188
原文节选
第二十五条（节选）　水资源短缺地区，应当根据水资源的供给能力确定城镇规模和建设项目。
主语或事项与履行记录
-/
def check_6a8723e49c97_25 : Rule :=
  ⟨"水资源短缺地区，", .subject, "应当根据水资源的供给能力确定城镇规模和建设项目"⟩
theorem rule_6a8723e49c97_25 (e : Evidence) :
    review check_6a8723e49c97_25 e = .supports ↔ e.scope check_6a8723e49c97_25.lead = .yes ∧
      e.subject check_6a8723e49c97_25.lead = .yes ∧ frameMatches check_6a8723e49c97_25 e = .yes ∧ e.excepted = .no ∧
      found check_6a8723e49c97_25 e true = true ∧ found check_6a8723e49c97_25 e false = false :=
  support_iff check_6a8723e49c97_25 e
example : tests check_6a8723e49c97_25 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第七条（节选）　承包草原应当相对集中，留出牧道、饮水点、配种点等公共用地，方便农牧民生产生活和草原的综合建设。
主语或事项与履行记录
-/
def check_5b8b8f54d7cc_7 : Rule :=
  ⟨"承包草原", .subject, "应当相对集中，留出牧道、饮水点、配种点等公共用地，方便农牧民生产生活和草原的综合建设"⟩
theorem rule_5b8b8f54d7cc_7 (e : Evidence) :
    review check_5b8b8f54d7cc_7 e = .supports ↔ e.scope check_5b8b8f54d7cc_7.lead = .yes ∧
      e.subject check_5b8b8f54d7cc_7.lead = .yes ∧ frameMatches check_5b8b8f54d7cc_7 e = .yes ∧ e.excepted = .no ∧
      found check_5b8b8f54d7cc_7 e true = true ∧ found check_5b8b8f54d7cc_7 e false = false :=
  support_iff check_5b8b8f54d7cc_7 e
example : tests check_5b8b8f54d7cc_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701726dbe6e982fab
原文节选
第七十七条（节选）　乘车人乘坐公共汽车和长途汽车，应当在停靠站或者指定地点依次候车，待车停稳后上下车。
主语或事项与履行记录
-/
def check_00d78b626194_77 : Rule :=
  ⟨"乘车人乘坐公共汽车和长途汽车，", .subject, "应当在停靠站或者指定地点依次候车，待车停稳后上下车"⟩
theorem rule_00d78b626194_77 (e : Evidence) :
    review check_00d78b626194_77 e = .supports ↔ e.scope check_00d78b626194_77.lead = .yes ∧
      e.subject check_00d78b626194_77.lead = .yes ∧ frameMatches check_00d78b626194_77 e = .yes ∧ e.excepted = .no ∧
      found check_00d78b626194_77 e true = true ∧ found check_00d78b626194_77 e false = false :=
  support_iff check_00d78b626194_77 e
example : tests check_00d78b626194_77 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c98aa3945bf
原文节选
第十三条（节选）　邮政企业根据社会需要和国土空间规划要求，经相关部门批准在公共场所设置的邮筒（箱）、邮政报刊亭等公用设施，免交城市道路占用费等相关费用，有关部门应当在选址、用地、供电等方面给予支持。
主语或事项与履行记录
-/
def check_8bdce6e75612_13 : Rule :=
  ⟨"邮政企业根据社会需要和国土空间规划要求，经相关部门批准在公共场所设置的邮筒（箱）、邮政报刊亭等公用设施，免交城市道路占用费等相关费用，有关部门", .subject, "应当在选址、用地、供电等方面给予支持"⟩
theorem rule_8bdce6e75612_13 (e : Evidence) :
    review check_8bdce6e75612_13 e = .supports ↔ e.scope check_8bdce6e75612_13.lead = .yes ∧
      e.subject check_8bdce6e75612_13.lead = .yes ∧ frameMatches check_8bdce6e75612_13 e = .yes ∧ e.excepted = .no ∧
      found check_8bdce6e75612_13 e true = true ∧ found check_8bdce6e75612_13 e false = false :=
  support_iff check_8bdce6e75612_13 e
example : tests check_8bdce6e75612_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第十条（节选）　协商双方应当各确定一名首席协商代表。
主语或事项与履行记录
-/
def check_b260650b176f_10 : Rule :=
  ⟨"协商双方", .subject, "应当各确定一名首席协商代表"⟩
theorem rule_b260650b176f_10 (e : Evidence) :
    review check_b260650b176f_10 e = .supports ↔ e.scope check_b260650b176f_10.lead = .yes ∧
      e.subject check_b260650b176f_10.lead = .yes ∧ frameMatches check_b260650b176f_10 e = .yes ∧ e.excepted = .no ∧
      found check_b260650b176f_10 e true = true ∧ found check_b260650b176f_10 e false = false :=
  support_iff check_b260650b176f_10 e
example : tests check_b260650b176f_10 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十九条（节选）　集体合同发生争议时，协商双方应当维护正常的生产、工作秩序。
办理场合与履行记录
-/
def check_b260650b176f_49 : Rule :=
  ⟨"集体合同发生争议时，协商双方", .event, "应当维护正常的生产、工作秩序"⟩
theorem rule_b260650b176f_49 (e : Evidence) :
    review check_b260650b176f_49 e = .supports ↔ e.scope check_b260650b176f_49.lead = .yes ∧
      e.subject check_b260650b176f_49.lead = .yes ∧ frameMatches check_b260650b176f_49 e = .yes ∧ e.excepted = .no ∧
      found check_b260650b176f_49 e true = true ∧ found check_b260650b176f_49 e false = false :=
  support_iff check_b260650b176f_49 e
example : tests check_b260650b176f_49 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《甘肃省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a93048016615
原文节选
第四条（节选）　保护非物质文化遗产，应当注重其真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展。
主语或事项与履行记录
-/
def check_3ff8b573fae6_4 : Rule :=
  ⟨"保护非物质文化遗产，", .subject, "应当注重其真实性、整体性和传承性，有利于增强中华民族的文化认同，有利于维护国家统一和民族团结，有利于促进社会和谐和可持续发展"⟩
theorem rule_3ff8b573fae6_4 (e : Evidence) :
    review check_3ff8b573fae6_4 e = .supports ↔ e.scope check_3ff8b573fae6_4.lead = .yes ∧
      e.subject check_3ff8b573fae6_4.lead = .yes ∧ frameMatches check_3ff8b573fae6_4 e = .yes ∧ e.excepted = .no ∧
      found check_3ff8b573fae6_4 e true = true ∧ found check_3ff8b573fae6_4 e false = false :=
  support_iff check_3ff8b573fae6_4 e
example : tests check_3ff8b573fae6_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第三条（节选）　高标准农田建设管理应当按照量质并重、系统推进、永续利用的要求，坚持政府主导、社会参与，统筹规划、分步实施，用养结合、建管并重，因地制宜、综合治理的原则，健全完善多元投入保障机制，提高建设标准和质量。
主语或事项与履行记录
-/
def check_49d6357abb60_3 : Rule :=
  ⟨"高标准农田建设管理", .subject, "应当按照量质并重、系统推进、永续利用的要求，坚持政府主导、社会参与，统筹规划、分步实施，用养结合、建管并重，因地制宜、综合治理的原则，健全完善多元投入保障机制，提高建设标准和质量"⟩
theorem rule_49d6357abb60_3 (e : Evidence) :
    review check_49d6357abb60_3 e = .supports ↔ e.scope check_49d6357abb60_3.lead = .yes ∧
      e.subject check_49d6357abb60_3.lead = .yes ∧ frameMatches check_49d6357abb60_3 e = .yes ∧ e.excepted = .no ∧
      found check_49d6357abb60_3 e true = true ∧ found check_49d6357abb60_3 e false = false :=
  support_iff check_49d6357abb60_3 e
example : tests check_49d6357abb60_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃省黄河流域生态保护和高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a041fac85c0960
原文节选
第七十四条（节选）　黄河流域县级以上人民政府应当以保护传承弘扬黄河文化为重点，依托黄河上游文明发祥展示高地、中华民族共同体构建示范高地、黄河文化交流互鉴创新示范高地、新时代红色文化传承弘扬高地、西部生态文明建设示范高地建设，促进文化产业与农业、水利、制造业、交通运输业、服务业等深度融合，为西部生态环境治理和绿色发展提供新动能。
主语或事项与履行记录
-/
def check_480693c61ae8_74 : Rule :=
  ⟨"黄河流域县级以上人民政府", .subject, "应当以保护传承弘扬黄河文化为重点，依托黄河上游文明发祥展示高地、中华民族共同体构建示范高地、黄河文化交流互鉴创新示范高地、新时代红色文化传承弘扬高地、西部生态文明建设示范高地建设，促进文化产业与农业、水利、制造业、交通运输业、服务业等深度融合，为西部生态环境治理和绿色发展提供新动能"⟩
theorem rule_480693c61ae8_74 (e : Evidence) :
    review check_480693c61ae8_74 e = .supports ↔ e.scope check_480693c61ae8_74.lead = .yes ∧
      e.subject check_480693c61ae8_74.lead = .yes ∧ frameMatches check_480693c61ae8_74 e = .yes ∧ e.excepted = .no ∧
      found check_480693c61ae8_74 e true = true ∧ found check_480693c61ae8_74 e false = false :=
  support_iff check_480693c61ae8_74 e
set_option maxRecDepth 4096 in
example : tests check_480693c61ae8_74 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《甘肃祁连山国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01679afeb11f1e43
原文节选
第四条（节选）　保护区必须以管护为主，全面深入科学论证，因地制宜开展封山育林育草等生态修复工作，不断扩大林草植被面积，加强冰川、湿地、冻土和野生动植物保护，服从国家主体功能区划确定的重点生态功能区定位，提高生态服务功能。
主语或事项与履行记录
-/
def check_1e1f4e18ed9e_4 : Rule :=
  ⟨"保护区", .subject, "必须以管护为主，全面深入科学论证，因地制宜开展封山育林育草等生态修复工作，不断扩大林草植被面积，加强冰川、湿地、冻土和野生动植物保护，服从国家主体功能区划确定的重点生态功能区定位，提高生态服务功能"⟩
theorem rule_1e1f4e18ed9e_4 (e : Evidence) :
    review check_1e1f4e18ed9e_4 e = .supports ↔ e.scope check_1e1f4e18ed9e_4.lead = .yes ∧
      e.subject check_1e1f4e18ed9e_4.lead = .yes ∧ frameMatches check_1e1f4e18ed9e_4 e = .yes ∧ e.excepted = .no ∧
      found check_1e1f4e18ed9e_4 e true = true ∧ found check_1e1f4e18ed9e_4 e false = false :=
  support_iff check_1e1f4e18ed9e_4 e
example : tests check_1e1f4e18ed9e_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
