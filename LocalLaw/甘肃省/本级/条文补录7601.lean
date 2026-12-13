import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘肃敦煌莫高窟保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cbd2f4d3a
原文节选
第六条（节选）　敦煌莫高窟的保护应当纳入全省国民经济和社会发展计划及敦煌市城乡建设总体规划。
正向行为及其限定核对
-/
def check_5c4892e7d977_6 : Rule :=
  ⟨"敦煌莫高窟的保护", .duty, none, "纳入", "全省国民经济和社会发展计划及敦煌市城乡建设总体规划"⟩
theorem rule_5c4892e7d977_6 (e : Evidence) :
    review check_5c4892e7d977_6 e = .fulfilled ∨ review check_5c4892e7d977_6 e = .exercised ∨
      review check_5c4892e7d977_6 e = .prohibited ↔ occurred check_5c4892e7d977_6 e :=
  event_iff check_5c4892e7d977_6 e
example : tests check_5c4892e7d977_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃炳灵寺石窟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94970872ad4
原文节选
第十六条（节选）　在保护范围和建设控制地带内不得建设污染炳灵寺石窟及其环境的设施，
禁止行为与对象同案核对
-/
def check_7e3216d586dd_16 : Rule :=
  ⟨"在保护范围和建设控制地带内", .ban, none, "建设", "污染炳灵寺石窟及其环境的设施"⟩
theorem rule_7e3216d586dd_16 (e : Evidence) :
    review check_7e3216d586dd_16 e = .fulfilled ∨ review check_7e3216d586dd_16 e = .exercised ∨
      review check_7e3216d586dd_16 e = .prohibited ↔ occurred check_7e3216d586dd_16 e :=
  event_iff check_7e3216d586dd_16 e
example : tests check_7e3216d586dd_16 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省中小学校安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177051466330610
原文节选
第六条（节选）　民办学校举办者应当保障学校日常安全工作所需经费。
正向行为及其限定核对
-/
def check_a5c6ea98f137_6 : Rule :=
  ⟨"民办学校举办者", .duty, none, "保障", "学校日常安全工作所需经费"⟩
theorem rule_a5c6ea98f137_6 (e : Evidence) :
    review check_a5c6ea98f137_6 e = .fulfilled ∨ review check_a5c6ea98f137_6 e = .exercised ∨
      review check_a5c6ea98f137_6 e = .prohibited ↔ occurred check_a5c6ea98f137_6 e :=
  event_iff check_a5c6ea98f137_6 e
example : tests check_a5c6ea98f137_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第四条（节选）　义务教育应当贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_94d3dd12bdde_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_94d3dd12bdde_4 (e : Evidence) :
    review check_94d3dd12bdde_4 e = .fulfilled ∨ review check_94d3dd12bdde_4 e = .exercised ∨
      review check_94d3dd12bdde_4 e = .prohibited ↔ occurred check_94d3dd12bdde_4 e :=
  event_iff check_94d3dd12bdde_4 e
example : tests check_94d3dd12bdde_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第三十三条（节选）　学校和教师不得占用国家法定节假日、休息日及寒暑假，
禁止行为与对象同案核对
-/
def check_94d3dd12bdde_33 : Rule :=
  ⟨"学校和教师", .ban, none, "占用", "国家法定节假日、休息日及寒暑假"⟩
theorem rule_94d3dd12bdde_33 (e : Evidence) :
    review check_94d3dd12bdde_33 e = .fulfilled ∨ review check_94d3dd12bdde_33 e = .exercised ∨
      review check_94d3dd12bdde_33 e = .prohibited ↔ occurred check_94d3dd12bdde_33 e :=
  event_iff check_94d3dd12bdde_33 e
example : tests check_94d3dd12bdde_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853c92cffb2a60
原文节选
第四十五条（节选）　教育教学工作应当符合教育规律和学生身心发展特点，
正向行为及其限定核对
-/
def check_94d3dd12bdde_45 : Rule :=
  ⟨"教育教学工作", .duty, none, "符合", "教育规律和学生身心发展特点"⟩
theorem rule_94d3dd12bdde_45 (e : Evidence) :
    review check_94d3dd12bdde_45 e = .fulfilled ∨ review check_94d3dd12bdde_45 e = .exercised ∨
      review check_94d3dd12bdde_45 e = .prohibited ↔ occurred check_94d3dd12bdde_45 e :=
  event_iff check_94d3dd12bdde_45 e
example : tests check_94d3dd12bdde_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018537ce6cfb2583
原文节选
第三条（节选）　促进乡村振兴应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_27fb002d2d23_3 : Rule :=
  ⟨"促进乡村振兴", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_27fb002d2d23_3 (e : Evidence) :
    review check_27fb002d2d23_3 e = .fulfilled ∨ review check_27fb002d2d23_3 e = .exercised ∨
      review check_27fb002d2d23_3 e = .prohibited ↔ occurred check_27fb002d2d23_3 e :=
  event_iff check_27fb002d2d23_3 e
example : tests check_27fb002d2d23_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第六条（节选）　乡镇人民代表大会及其主席团的工作经费和乡镇人民代表大会代表活动经费，应当列入本级财政预算予以保障，
正向行为及其限定核对
-/
def check_1c91a4cc3275_6 : Rule :=
  ⟨"乡镇人民代表大会及其主席团的工作经费和乡镇人民代表大会代表活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_1c91a4cc3275_6 (e : Evidence) :
    review check_1c91a4cc3275_6 e = .fulfilled ∨ review check_1c91a4cc3275_6 e = .exercised ∨
      review check_1c91a4cc3275_6 e = .prohibited ↔ occurred check_1c91a4cc3275_6 e :=
  event_iff check_1c91a4cc3275_6 e
example : tests check_1c91a4cc3275_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f021828916f4e
原文节选
第六十条（节选）　乡镇人民代表大会代表执行代表职务，代表所在单位应当给予时间保障，
正向行为及其限定核对
-/
def check_1c91a4cc3275_60 : Rule :=
  ⟨"乡镇人民代表大会代表执行代表职务，代表所在单位", .duty, none, "给予", "时间保障"⟩
theorem rule_1c91a4cc3275_60 (e : Evidence) :
    review check_1c91a4cc3275_60 e = .fulfilled ∨ review check_1c91a4cc3275_60 e = .exercised ∨
      review check_1c91a4cc3275_60 e = .prohibited ↔ occurred check_1c91a4cc3275_60 e :=
  event_iff check_1c91a4cc3275_60 e
example : tests check_1c91a4cc3275_60 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bed0d363e6c
原文节选
第八条（节选）　生产者应当严格执行产品质量出厂检验制度。
正向行为及其限定核对
-/
def check_23e5babcda3f_8 : Rule :=
  ⟨"生产者", .duty, (some "严格"), "执行", "产品质量出厂检验制度"⟩
theorem rule_23e5babcda3f_8 (e : Evidence) :
    review check_23e5babcda3f_8 e = .fulfilled ∨ review check_23e5babcda3f_8 e = .exercised ∨
      review check_23e5babcda3f_8 e = .prohibited ↔ occurred check_23e5babcda3f_8 e :=
  event_iff check_23e5babcda3f_8 e
example : tests check_23e5babcda3f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十条（节选）　单位会计工作岗位的设置，应当符合不相容岗位相互分离、相互制约的内部控制规范要求。
正向行为及其限定核对
-/
def check_e3ba323f7c05_10 : Rule :=
  ⟨"单位会计工作岗位的设置，", .duty, none, "符合", "不相容岗位相互分离、相互制约的内部控制规范要求"⟩
theorem rule_e3ba323f7c05_10 (e : Evidence) :
    review check_e3ba323f7c05_10 e = .fulfilled ∨ review check_e3ba323f7c05_10 e = .exercised ∨
      review check_e3ba323f7c05_10 e = .prohibited ↔ occurred check_e3ba323f7c05_10 e :=
  event_iff check_e3ba323f7c05_10 e
example : tests check_e3ba323f7c05_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第二十六条（节选）　单位应当依法接受有关部门实施的监督检查，
正向行为及其限定核对
-/
def check_e3ba323f7c05_26 : Rule :=
  ⟨"单位", .duty, (some "依法"), "接受", "有关部门实施的监督检查"⟩
theorem rule_e3ba323f7c05_26 (e : Evidence) :
    review check_e3ba323f7c05_26 e = .fulfilled ∨ review check_e3ba323f7c05_26 e = .exercised ∨
      review check_e3ba323f7c05_26 e = .prohibited ↔ occurred check_e3ba323f7c05_26 e :=
  event_iff check_e3ba323f7c05_26 e
example : tests check_e3ba323f7c05_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十九条（节选）　全民健身活动承办者应当做好全民健身活动各项保障工作，
正向行为及其限定核对
-/
def check_646e60b1800d_19 : Rule :=
  ⟨"全民健身活动承办者", .duty, none, "做好", "全民健身活动各项保障工作"⟩
theorem rule_646e60b1800d_19 (e : Evidence) :
    review check_646e60b1800d_19 e = .fulfilled ∨ review check_646e60b1800d_19 e = .exercised ∨
      review check_646e60b1800d_19 e = .prohibited ↔ occurred check_646e60b1800d_19 e :=
  event_iff check_646e60b1800d_19 e
example : tests check_646e60b1800d_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十条（节选）　公共图书馆、公共图书馆分馆或者基层服务点的每周开放时间应当符合国家有关标准，
正向行为及其限定核对
-/
def check_096982c4a34c_30 : Rule :=
  ⟨"公共图书馆、公共图书馆分馆或者基层服务点的每周开放时间", .duty, none, "符合", "国家有关标准"⟩
theorem rule_096982c4a34c_30 (e : Evidence) :
    review check_096982c4a34c_30 e = .fulfilled ∨ review check_096982c4a34c_30 e = .exercised ∨
      review check_096982c4a34c_30 e = .prohibited ↔ occurred check_096982c4a34c_30 e :=
  event_iff check_096982c4a34c_30 e
example : tests check_096982c4a34c_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第三十六条（节选）　政府设立的公共图书馆应当依法加强馆内古籍和其他珍贵、易损文献信息的保护，
正向行为及其限定核对
-/
def check_096982c4a34c_36 : Rule :=
  ⟨"政府设立的公共图书馆", .duty, (some "依法"), "加强", "馆内古籍和其他珍贵、易损文献信息的保护"⟩
theorem rule_096982c4a34c_36 (e : Evidence) :
    review check_096982c4a34c_36 e = .fulfilled ∨ review check_096982c4a34c_36 e = .exercised ∨
      review check_096982c4a34c_36 e = .prohibited ↔ occurred check_096982c4a34c_36 e :=
  event_iff check_096982c4a34c_36 e
example : tests check_096982c4a34c_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第四十二条（节选）　公共图书馆应当改善服务条件，
正向行为及其限定核对
-/
def check_096982c4a34c_42 : Rule :=
  ⟨"公共图书馆", .duty, none, "改善", "服务条件"⟩
theorem rule_096982c4a34c_42 (e : Evidence) :
    review check_096982c4a34c_42 e = .fulfilled ∨ review check_096982c4a34c_42 e = .exercised ∨
      review check_096982c4a34c_42 e = .prohibited ↔ occurred check_096982c4a34c_42 e :=
  event_iff check_096982c4a34c_42 e
example : tests check_096982c4a34c_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第七条（节选）　兰白自创区建设应当纳入本省国民经济和社会发展规划，
正向行为及其限定核对
-/
def check_32685eeb93e6_7 : Rule :=
  ⟨"兰白自创区建设", .duty, none, "纳入", "本省国民经济和社会发展规划"⟩
theorem rule_32685eeb93e6_7 (e : Evidence) :
    review check_32685eeb93e6_7 e = .fulfilled ∨ review check_32685eeb93e6_7 e = .exercised ∨
      review check_32685eeb93e6_7 e = .prohibited ↔ occurred check_32685eeb93e6_7 e :=
  event_iff check_32685eeb93e6_7 e
example : tests check_32685eeb93e6_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省兰州白银国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee92a0182d3d8df300fe2
原文节选
第二十三条（节选）　兰白自创区应当推进科研管理改革，
正向行为及其限定核对
-/
def check_32685eeb93e6_23 : Rule :=
  ⟨"兰白自创区", .duty, none, "推进", "科研管理改革"⟩
theorem rule_32685eeb93e6_23 (e : Evidence) :
    review check_32685eeb93e6_23 e = .fulfilled ∨ review check_32685eeb93e6_23 e = .exercised ∨
      review check_32685eeb93e6_23 e = .prohibited ↔ occurred check_32685eeb93e6_23 e :=
  event_iff check_32685eeb93e6_23 e
example : tests check_32685eeb93e6_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a520257d103d7
原文节选
第三十九条（节选）　农产品生产企业、农民专业合作经济组织、农产品批发市场设立的自检机构，应当具有相应的检测设备、技术人员和管理制度。
正向行为及其限定核对
-/
def check_f553e5b81196_39 : Rule :=
  ⟨"农产品生产企业、农民专业合作经济组织、农产品批发市场设立的自检机构，", .duty, none, "具有", "相应的检测设备、技术人员和管理制度"⟩
theorem rule_f553e5b81196_39 (e : Evidence) :
    review check_f553e5b81196_39 e = .fulfilled ∨ review check_f553e5b81196_39 e = .exercised ∨
      review check_f553e5b81196_39 e = .prohibited ↔ occurred check_f553e5b81196_39 e :=
  event_iff check_f553e5b81196_39 e
example : tests check_f553e5b81196_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十二条（节选）　农村生活垃圾填埋场的选址，应当符合县乡级国土空间规划、环境卫生专业规划，
正向行为及其限定核对
-/
def check_fb350007d8fa_12 : Rule :=
  ⟨"农村生活垃圾填埋场的选址，", .duty, none, "符合", "县乡级国土空间规划、环境卫生专业规划"⟩
theorem rule_fb350007d8fa_12 (e : Evidence) :
    review check_fb350007d8fa_12 e = .fulfilled ∨ review check_fb350007d8fa_12 e = .exercised ∨
      review check_fb350007d8fa_12 e = .prohibited ↔ occurred check_fb350007d8fa_12 e :=
  event_iff check_fb350007d8fa_12 e
example : tests check_fb350007d8fa_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0650014690ad1
原文节选
第十九条（节选）　禁止随意焚烧农村生活垃圾。
禁止行为明示修饰语核对
-/
def check_fb350007d8fa_19 : Rule :=
  ⟨"", .ban, (some "随意"), "焚烧", "农村生活垃圾"⟩
theorem rule_fb350007d8fa_19 (e : Evidence) :
    review check_fb350007d8fa_19 e = .fulfilled ∨ review check_fb350007d8fa_19 e = .exercised ∨
      review check_fb350007d8fa_19 e = .prohibited ↔ occurred check_fb350007d8fa_19 e :=
  event_iff check_fb350007d8fa_19 e
example : tests check_fb350007d8fa_19 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省农村能源条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b23d69742b9f
原文节选
第二十三条（节选）　从事农村能源工程设计、施工、监理、物管、维修的单位和个人，应当具有相应的资质、资格证书和技术等级证书。
正向行为及其限定核对
-/
def check_81a17cc5c82d_23 : Rule :=
  ⟨"从事农村能源工程设计、施工、监理、物管、维修的单位和个人，", .duty, none, "具有", "相应的资质、资格证书和技术等级证书"⟩
theorem rule_81a17cc5c82d_23 (e : Evidence) :
    review check_81a17cc5c82d_23 e = .fulfilled ∨ review check_81a17cc5c82d_23 e = .exercised ∨
      review check_81a17cc5c82d_23 e = .prohibited ↔ occurred check_81a17cc5c82d_23 e :=
  event_iff check_81a17cc5c82d_23 e
example : tests check_81a17cc5c82d_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农村集体财产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b50309fbf550b
原文节选
第二十条（节选）　农村集体建设用地收益应当纳入账内核算，
正向行为及其限定核对
-/
def check_2af2d57af4c8_20 : Rule :=
  ⟨"农村集体建设用地收益", .duty, none, "纳入", "账内核算"⟩
theorem rule_2af2d57af4c8_20 (e : Evidence) :
    review check_2af2d57af4c8_20 e = .fulfilled ∨ review check_2af2d57af4c8_20 e = .exercised ∨
      review check_2af2d57af4c8_20 e = .prohibited ↔ occurred check_2af2d57af4c8_20 e :=
  event_iff check_2af2d57af4c8_20 e
example : tests check_2af2d57af4c8_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农村饮用水供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0420775d909d8
原文节选
第十五条（节选）　新建、改建、扩建农村饮用水集中供水工程应当符合相关流域综合规划和区域综合规划，
正向行为及其限定核对
-/
def check_8a8a1fd97796_15 : Rule :=
  ⟨"新建、改建、扩建农村饮用水集中供水工程", .duty, none, "符合", "相关流域综合规划和区域综合规划"⟩
theorem rule_8a8a1fd97796_15 (e : Evidence) :
    review check_8a8a1fd97796_15 e = .fulfilled ∨ review check_8a8a1fd97796_15 e = .exercised ∨
      review check_8a8a1fd97796_15 e = .prohibited ↔ occurred check_8a8a1fd97796_15 e :=
  event_iff check_8a8a1fd97796_15 e
example : tests check_8a8a1fd97796_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第十八条（节选）　从事农民教育培训的机构应当具有能满足农民教育培训的师资力量、技术队伍和与教育培训规模相适应的场所。
正向行为及其限定核对
-/
def check_5eb2087f7e16_18 : Rule :=
  ⟨"从事农民教育培训的机构", .duty, none, "具有", "能满足农民教育培训的师资力量、技术队伍和与教育培训规模相适应的场所"⟩
theorem rule_5eb2087f7e16_18 (e : Evidence) :
    review check_5eb2087f7e16_18 e = .fulfilled ∨ review check_5eb2087f7e16_18 e = .exercised ∨
      review check_5eb2087f7e16_18 e = .prohibited ↔ occurred check_5eb2087f7e16_18 e :=
  event_iff check_5eb2087f7e16_18 e
example : tests check_5eb2087f7e16_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十条（节选）　在开展农业先进适用技术、农业职业技能、农村劳动力转移就业技能和农民创业能力教育培训的同时，应当进行科学文化、法律政策、权益维护、安全生产、卫生健康、文明素养等方面的教育培训。
正向行为及其限定核对
-/
def check_5eb2087f7e16_20 : Rule :=
  ⟨"在开展农业先进适用技术、农业职业技能、农村劳动力转移就业技能和农民创业能力教育培训的同时，", .duty, none, "进行", "科学文化、法律政策、权益维护、安全生产、卫生健康、文明素养等方面的教育培训"⟩
theorem rule_5eb2087f7e16_20 (e : Evidence) :
    review check_5eb2087f7e16_20 e = .fulfilled ∨ review check_5eb2087f7e16_20 e = .exercised ∨
      review check_5eb2087f7e16_20 e = .prohibited ↔ occurred check_5eb2087f7e16_20 e :=
  event_iff check_5eb2087f7e16_20 e
example : tests check_5eb2087f7e16_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省农民教育培训条例》
https://flk.npc.gov.cn/detail?id=ff80818182d3e4cf0182d408b63c0114
原文节选
第二十一条（节选）　农民教育培训可以采取定点集中、现场示范、参观考察、进村入户、订单培训、定向培训、顶岗实习、校企联合等方式进行。
可选行为及其限定核对
-/
def check_5eb2087f7e16_21 : Rule :=
  ⟨"农民教育培训", .option, none, "采取", "定点集中、现场示范、参观考察、进村入户、订单培训、定向培训、顶岗实习、校企联合等方式进行"⟩
theorem rule_5eb2087f7e16_21 (e : Evidence) :
    review check_5eb2087f7e16_21 e = .fulfilled ∨ review check_5eb2087f7e16_21 e = .exercised ∨
      review check_5eb2087f7e16_21 e = .prohibited ↔ occurred check_5eb2087f7e16_21 e :=
  event_iff check_5eb2087f7e16_21 e
example : tests check_5eb2087f7e16_21 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《甘肃省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193fb90a58a62d1
原文节选
第七条（节选）　人民代表大会常务委员会开展备案审查工作应当贯彻全过程人民民主理念，
正向行为及其限定核对
-/
def check_d8449a05defa_7 : Rule :=
  ⟨"人民代表大会常务委员会开展备案审查工作", .duty, none, "贯彻", "全过程人民民主理念"⟩
theorem rule_d8449a05defa_7 (e : Evidence) :
    review check_d8449a05defa_7 e = .fulfilled ∨ review check_d8449a05defa_7 e = .exercised ∨
      review check_d8449a05defa_7 e = .prohibited ↔ occurred check_d8449a05defa_7 e :=
  event_iff check_d8449a05defa_7 e
example : tests check_d8449a05defa_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a041fe95854f24
原文节选
第九条（节选）　排放工业噪声的企业事业单位和其他生产经营者，应当加强固定设备、运输工具、货物装卸等噪声源管理，
正向行为及其限定核对
-/
def check_cf53ef22d39b_9 : Rule :=
  ⟨"排放工业噪声的企业事业单位和其他生产经营者，", .duty, none, "加强", "固定设备、运输工具、货物装卸等噪声源管理"⟩
theorem rule_cf53ef22d39b_9 (e : Evidence) :
    review check_cf53ef22d39b_9 e = .fulfilled ∨ review check_cf53ef22d39b_9 e = .exercised ∨
      review check_cf53ef22d39b_9 e = .prohibited ↔ occurred check_cf53ef22d39b_9 e :=
  event_iff check_cf53ef22d39b_9 e
example : tests check_cf53ef22d39b_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c008772415d
原文节选
第十四条（节选）　地方立法所需经费，应当列入本级财政预算。
正向行为及其限定核对
-/
def check_32091514bb1a_14 : Rule :=
  ⟨"地方立法所需经费，", .duty, none, "列入", "本级财政预算"⟩
theorem rule_32091514bb1a_14 (e : Evidence) :
    review check_32091514bb1a_14 e = .fulfilled ∨ review check_32091514bb1a_14 e = .exercised ∨
      review check_32091514bb1a_14 e = .prohibited ↔ occurred check_32091514bb1a_14 e :=
  event_iff check_32091514bb1a_14 e
example : tests check_32091514bb1a_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第七条（节选）　重大建设工程、可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，应当进行地震安全性评价。
正向行为及其限定核对
-/
def check_d934c067feff_7 : Rule :=
  ⟨"重大建设工程、可能发生严重次生灾害的建设工程以及国家和本省规定的其他建设工程，", .duty, none, "进行", "地震安全性评价"⟩
theorem rule_d934c067feff_7 (e : Evidence) :
    review check_d934c067feff_7 e = .fulfilled ∨ review check_d934c067feff_7 e = .exercised ∨
      review check_d934c067feff_7 e = .prohibited ↔ occurred check_d934c067feff_7 e :=
  event_iff check_d934c067feff_7 e
example : tests check_d934c067feff_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d5848a0bdd
原文节选
第八条（节选）　建设单位对应当进行地震安全性评价的建设工程，
正向行为及其限定核对
-/
def check_d934c067feff_8 : Rule :=
  ⟨"建设单位对", .duty, none, "进行", "地震安全性评价的建设工程"⟩
theorem rule_d934c067feff_8 (e : Evidence) :
    review check_d934c067feff_8 e = .fulfilled ∨ review check_d934c067feff_8 e = .exercised ∨
      review check_d934c067feff_8 e = .prohibited ↔ occurred check_d934c067feff_8 e :=
  event_iff check_d934c067feff_8 e
example : tests check_d934c067feff_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十六条（节选）　宗教团体、宗教院校、宗教活动场所注销或者终止的，应当进行财产清算，
正向行为及其限定核对
-/
def check_4bc68c1b298e_76 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所注销或者终止的，", .duty, none, "进行", "财产清算"⟩
theorem rule_4bc68c1b298e_76 (e : Evidence) :
    review check_4bc68c1b298e_76 e = .fulfilled ∨ review check_4bc68c1b298e_76 e = .exercised ∨
      review check_4bc68c1b298e_76 e = .prohibited ↔ occurred check_4bc68c1b298e_76 e :=
  event_iff check_4bc68c1b298e_76 e
example : tests check_4bc68c1b298e_76 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第四条（节选）　义务教育必须贯彻国家教育方针，
正向行为及其限定核对
-/
def check_8ea3a0226edc_4 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_8ea3a0226edc_4 (e : Evidence) :
    review check_8ea3a0226edc_4 e = .fulfilled ∨ review check_8ea3a0226edc_4 e = .exercised ∨
      review check_8ea3a0226edc_4 e = .prohibited ↔ occurred check_8ea3a0226edc_4 e :=
  event_iff check_8ea3a0226edc_4 e
example : tests check_8ea3a0226edc_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285dfb691d33
原文节选
第二十七条（节选）　任何单位或个人不得干扰学校正常教学秩序，
禁止行为与对象同案核对
-/
def check_8ea3a0226edc_27 : Rule :=
  ⟨"任何单位或个人", .ban, none, "干扰", "学校正常教学秩序"⟩
theorem rule_8ea3a0226edc_27 (e : Evidence) :
    review check_8ea3a0226edc_27 e = .fulfilled ∨ review check_8ea3a0226edc_27 e = .exercised ∨
      review check_8ea3a0226edc_27 e = .prohibited ↔ occurred check_8ea3a0226edc_27 e :=
  event_iff check_8ea3a0226edc_27 e
example : tests check_8ea3a0226edc_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcca64a153a10
原文节选
第十九条（节选）　社区综合服务设施建设应当纳入国土空间规划和社区发展相关专项规划，
正向行为及其限定核对
-/
def check_2a0cb65e55dd_19 : Rule :=
  ⟨"社区综合服务设施建设", .duty, none, "纳入", "国土空间规划和社区发展相关专项规划"⟩
theorem rule_2a0cb65e55dd_19 (e : Evidence) :
    review check_2a0cb65e55dd_19 e = .fulfilled ∨ review check_2a0cb65e55dd_19 e = .exercised ∨
      review check_2a0cb65e55dd_19 e = .prohibited ↔ occurred check_2a0cb65e55dd_19 e :=
  event_iff check_2a0cb65e55dd_19 e
example : tests check_2a0cb65e55dd_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第十条（节选）　企业主要负责人的近亲属，不得作为本单位工会委员会成员人选。
禁止行为与对象同案核对
-/
def check_78619d819541_10 : Rule :=
  ⟨"企业主要负责人的近亲属，", .ban, none, "作为", "本单位工会委员会成员人选"⟩
theorem rule_78619d819541_10 (e : Evidence) :
    review check_78619d819541_10 e = .fulfilled ∨ review check_78619d819541_10 e = .exercised ∨
      review check_78619d819541_10 e = .prohibited ↔ occurred check_78619d819541_10 e :=
  event_iff check_78619d819541_10 e
example : tests check_78619d819541_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第二十一条（节选）　集体合同草案和专项集体合同草案应当提交职工代表大会或者全体职工讨论通过。
正向行为及其限定核对
-/
def check_78619d819541_21 : Rule :=
  ⟨"集体合同草案和专项集体合同草案", .duty, none, "提交", "职工代表大会或者全体职工讨论通过"⟩
theorem rule_78619d819541_21 (e : Evidence) :
    review check_78619d819541_21 e = .fulfilled ∨ review check_78619d819541_21 e = .exercised ∨
      review check_78619d819541_21 e = .prohibited ↔ occurred check_78619d819541_21 e :=
  event_iff check_78619d819541_21 e
example : tests check_78619d819541_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第八条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人抚养、教育、保护未成年人。
正向行为及其限定核对
-/
def check_48f5db816f89_8 : Rule :=
  ⟨"共同生活的其他成年家庭成员", .duty, none, "协助", "未成年人的父母或者其他监护人抚养、教育、保护未成年人"⟩
theorem rule_48f5db816f89_8 (e : Evidence) :
    review check_48f5db816f89_8 e = .fulfilled ∨ review check_48f5db816f89_8 e = .exercised ∨
      review check_48f5db816f89_8 e = .prohibited ↔ occurred check_48f5db816f89_8 e :=
  event_iff check_48f5db816f89_8 e
example : tests check_48f5db816f89_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第十四条（节选）　幼儿园应当做好保育、教育工作，
正向行为及其限定核对
-/
def check_48f5db816f89_14 : Rule :=
  ⟨"幼儿园", .duty, none, "做好", "保育、教育工作"⟩
theorem rule_48f5db816f89_14 (e : Evidence) :
    review check_48f5db816f89_14 e = .fulfilled ∨ review check_48f5db816f89_14 e = .exercised ∨
      review check_48f5db816f89_14 e = .prohibited ↔ occurred check_48f5db816f89_14 e :=
  event_iff check_48f5db816f89_14 e
example : tests check_48f5db816f89_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de024c961076b
原文节选
第六十六条（节选）　各级人民政府应当保障具有接受普通教育能力、能适应校园生活的残疾未成年人就近在普通学校、幼儿园接受教育，
正向行为及其限定核对
-/
def check_48f5db816f89_66 : Rule :=
  ⟨"各级人民政府", .duty, none, "保障", "具有接受普通教育能力、能适应校园生活的残疾未成年人就近在普通学校、幼儿园接受教育"⟩
theorem rule_48f5db816f89_66 (e : Evidence) :
    review check_48f5db816f89_66 e = .fulfilled ∨ review check_48f5db816f89_66 e = .exercised ∨
      review check_48f5db816f89_66 e = .prohibited ↔ occurred check_48f5db816f89_66 e :=
  event_iff check_48f5db816f89_66 e
example : tests check_48f5db816f89_66 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十一条（节选）　省和市、州经济行政部门应当帮助民族自治地方发展民族工业，
正向行为及其限定核对
-/
def check_7db03e26753f_11 : Rule :=
  ⟨"省和市、州经济行政部门", .duty, none, "帮助", "民族自治地方发展民族工业"⟩
theorem rule_7db03e26753f_11 (e : Evidence) :
    review check_7db03e26753f_11 e = .fulfilled ∨ review check_7db03e26753f_11 e = .exercised ∨
      review check_7db03e26753f_11 e = .prohibited ↔ occurred check_7db03e26753f_11 e :=
  event_iff check_7db03e26753f_11 e
example : tests check_7db03e26753f_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十二条（节选）　省和市、州商务行政部门应当帮助民族自治地方发展民族贸易、对外贸易和边境贸易，
正向行为及其限定核对
-/
def check_7db03e26753f_12 : Rule :=
  ⟨"省和市、州商务行政部门", .duty, none, "帮助", "民族自治地方发展民族贸易、对外贸易和边境贸易"⟩
theorem rule_7db03e26753f_12 (e : Evidence) :
    review check_7db03e26753f_12 e = .fulfilled ∨ review check_7db03e26753f_12 e = .exercised ∨
      review check_7db03e26753f_12 e = .prohibited ↔ occurred check_7db03e26753f_12 e :=
  event_iff check_7db03e26753f_12 e
example : tests check_7db03e26753f_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第十六条（节选）　省、市农牧行政部门及有关部门应当帮助民族自治地方发展农牧业。
正向行为及其限定核对
-/
def check_7db03e26753f_16 : Rule :=
  ⟨"省、市农牧行政部门及有关部门", .duty, none, "帮助", "民族自治地方发展农牧业"⟩
theorem rule_7db03e26753f_16 (e : Evidence) :
    review check_7db03e26753f_16 e = .fulfilled ∨ review check_7db03e26753f_16 e = .exercised ∨
      review check_7db03e26753f_16 e = .prohibited ↔ occurred check_7db03e26753f_16 e :=
  event_iff check_7db03e26753f_16 e
example : tests check_7db03e26753f_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第二十九条（节选）　省、市科技行政部门应当帮助民族自治地方发展科技事业。
正向行为及其限定核对
-/
def check_7db03e26753f_29 : Rule :=
  ⟨"省、市科技行政部门", .duty, none, "帮助", "民族自治地方发展科技事业"⟩
theorem rule_7db03e26753f_29 (e : Evidence) :
    review check_7db03e26753f_29 e = .fulfilled ∨ review check_7db03e26753f_29 e = .exercised ∨
      review check_7db03e26753f_29 e = .prohibited ↔ occurred check_7db03e26753f_29 e :=
  event_iff check_7db03e26753f_29 e
example : tests check_7db03e26753f_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十一条（节选）　省和市、州体育行政部门应当改善民族自治地方体育基础设施条件，
正向行为及其限定核对
-/
def check_7db03e26753f_31 : Rule :=
  ⟨"省和市、州体育行政部门", .duty, none, "改善", "民族自治地方体育基础设施条件"⟩
theorem rule_7db03e26753f_31 (e : Evidence) :
    review check_7db03e26753f_31 e = .fulfilled ∨ review check_7db03e26753f_31 e = .exercised ∨
      review check_7db03e26753f_31 e = .prohibited ↔ occurred check_7db03e26753f_31 e :=
  event_iff check_7db03e26753f_31 e
example : tests check_7db03e26753f_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f04532d34
原文节选
第三十四条（节选）　省和市、州人口与计划生育行政部门应当帮助民族自治地方建立健全计划生育服务网络，
正向行为及其限定核对
-/
def check_7db03e26753f_34 : Rule :=
  ⟨"省和市、州人口与计划生育行政部门", .duty, none, "帮助", "民族自治地方建立健全计划生育服务网络"⟩
theorem rule_7db03e26753f_34 (e : Evidence) :
    review check_7db03e26753f_34 e = .fulfilled ∨ review check_7db03e26753f_34 e = .exercised ∨
      review check_7db03e26753f_34 e = .prohibited ↔ occurred check_7db03e26753f_34 e :=
  event_iff check_7db03e26753f_34 e
example : tests check_7db03e26753f_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第十条（节选）　流域范围内的区域规划应当服从流域规划，
正向行为及其限定核对
-/
def check_0c3c655e3f95_10 : Rule :=
  ⟨"流域范围内的区域规划", .duty, none, "服从", "流域规划"⟩
theorem rule_0c3c655e3f95_10 (e : Evidence) :
    review check_0c3c655e3f95_10 e = .fulfilled ∨ review check_0c3c655e3f95_10 e = .exercised ∨
      review check_0c3c655e3f95_10 e = .prohibited ↔ occurred check_0c3c655e3f95_10 e :=
  event_iff check_0c3c655e3f95_10 e
example : tests check_0c3c655e3f95_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十五条（节选）　新建、扩建、改建的建设项目涉及取水许可的，应当进行水资源论证，
正向行为及其限定核对
-/
def check_0c3c655e3f95_45 : Rule :=
  ⟨"新建、扩建、改建的建设项目涉及取水许可的，", .duty, none, "进行", "水资源论证"⟩
theorem rule_0c3c655e3f95_45 (e : Evidence) :
    review check_0c3c655e3f95_45 e = .fulfilled ∨ review check_0c3c655e3f95_45 e = .exercised ∨
      review check_0c3c655e3f95_45 e = .prohibited ↔ occurred check_0c3c655e3f95_45 e :=
  event_iff check_0c3c655e3f95_45 e
example : tests check_0c3c655e3f95_45 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04203142c4f41
原文节选
第四十六条（节选）　宾馆、餐饮、娱乐、洗浴、文化体育设施、办公楼及居民住宅等应当安装符合标准的节约用水器具。
正向行为及其限定核对
-/
def check_0c3c655e3f95_46 : Rule :=
  ⟨"宾馆、餐饮、娱乐、洗浴、文化体育设施、办公楼及居民住宅等", .duty, none, "安装", "符合标准的节约用水器具"⟩
theorem rule_0c3c655e3f95_46 (e : Evidence) :
    review check_0c3c655e3f95_46 e = .fulfilled ∨ review check_0c3c655e3f95_46 e = .exercised ∨
      review check_0c3c655e3f95_46 e = .prohibited ↔ occurred check_0c3c655e3f95_46 e :=
  event_iff check_0c3c655e3f95_46 e
example : tests check_0c3c655e3f95_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三十五条（节选）　有关单位和个人应当服从人民政府的指挥和安排，
正向行为及其限定核对
-/
def check_3d2631f4608e_35 : Rule :=
  ⟨"有关单位和个人", .duty, none, "服从", "人民政府的指挥和安排"⟩
theorem rule_3d2631f4608e_35 (e : Evidence) :
    review check_3d2631f4608e_35 e = .fulfilled ∨ review check_3d2631f4608e_35 e = .exercised ∨
      review check_3d2631f4608e_35 e = .prohibited ↔ occurred check_3d2631f4608e_35 e :=
  event_iff check_3d2631f4608e_35 e
example : tests check_3d2631f4608e_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cf94f5d542b05
原文节选
第三十四条（节选）　与防洪有关的水利工程设施采取承包、租赁、股份制或者股份合作制等方式经营的，经营者应当承担相应的防洪责任，
正向行为及其限定核对
-/
def check_1f2c3ed51a00_34 : Rule :=
  ⟨"与防洪有关的水利工程设施采取承包、租赁、股份制或者股份合作制等方式经营的，经营者", .duty, none, "承担", "相应的防洪责任"⟩
theorem rule_1f2c3ed51a00_34 (e : Evidence) :
    review check_1f2c3ed51a00_34 e = .fulfilled ∨ review check_1f2c3ed51a00_34 e = .exercised ∨
      review check_1f2c3ed51a00_34 e = .prohibited ↔ occurred check_1f2c3ed51a00_34 e :=
  event_iff check_1f2c3ed51a00_34 e
example : tests check_1f2c3ed51a00_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b506db251505e
原文节选
第二十条（节选）　居民委员会成员候选人应当具备《中华人民共和国城市居民委员会组织法》等法律、法规规定的条件。
正向行为及其限定核对
-/
def check_844369fb9bf6_20 : Rule :=
  ⟨"居民委员会成员候选人", .duty, none, "具备", "《中华人民共和国城市居民委员会组织法》等法律、法规规定的条件"⟩
theorem rule_844369fb9bf6_20 (e : Evidence) :
    review check_844369fb9bf6_20 e = .fulfilled ∨ review check_844369fb9bf6_20 e = .exercised ∨
      review check_844369fb9bf6_20 e = .prohibited ↔ occurred check_844369fb9bf6_20 e :=
  event_iff check_844369fb9bf6_20 e
example : tests check_844369fb9bf6_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十六条（节选）　编制建设工程勘察、设计文件应当体现适用、经济、安全、绿色、美观的要求，
正向行为及其限定核对
-/
def check_87475d177329_16 : Rule :=
  ⟨"编制建设工程勘察、设计文件", .duty, none, "体现", "适用、经济、安全、绿色、美观的要求"⟩
theorem rule_87475d177329_16 (e : Evidence) :
    review check_87475d177329_16 e = .fulfilled ∨ review check_87475d177329_16 e = .exercised ∨
      review check_87475d177329_16 e = .prohibited ↔ occurred check_87475d177329_16 e :=
  event_iff check_87475d177329_16 e
example : tests check_87475d177329_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省建设工程质量和建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c3487a7973150
原文节选
第六条（节选）　建设工程应当符合绿色、人文、科技的建设理念，
正向行为及其限定核对
-/
def check_40eb5e28222a_6 : Rule :=
  ⟨"建设工程", .duty, none, "符合", "绿色、人文、科技的建设理念"⟩
theorem rule_40eb5e28222a_6 (e : Evidence) :
    review check_40eb5e28222a_6 e = .fulfilled ∨ review check_40eb5e28222a_6 e = .exercised ∨
      review check_40eb5e28222a_6 e = .prohibited ↔ occurred check_40eb5e28222a_6 e :=
  event_iff check_40eb5e28222a_6 e
example : tests check_40eb5e28222a_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三条（节选）　发展循环经济应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_4a43c0af6082_3 : Rule :=
  ⟨"发展循环经济", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_4a43c0af6082_3 (e : Evidence) :
    review check_4a43c0af6082_3 e = .fulfilled ∨ review check_4a43c0af6082_3 e = .exercised ∨
      review check_4a43c0af6082_3 e = .prohibited ↔ occurred check_4a43c0af6082_3 e :=
  event_iff check_4a43c0af6082_3 e
example : tests check_4a43c0af6082_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第二十三条（节选）　新建、改建、扩建的建筑物、构筑物，应当安装符合节水标准的用水器具。
正向行为及其限定核对
-/
def check_4a43c0af6082_23 : Rule :=
  ⟨"新建、改建、扩建的建筑物、构筑物，", .duty, none, "安装", "符合节水标准的用水器具"⟩
theorem rule_4a43c0af6082_23 (e : Evidence) :
    review check_4a43c0af6082_23 e = .fulfilled ∨ review check_4a43c0af6082_23 e = .exercised ∨
      review check_4a43c0af6082_23 e = .prohibited ↔ occurred check_4a43c0af6082_23 e :=
  event_iff check_4a43c0af6082_23 e
example : tests check_4a43c0af6082_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十一条（节选）　城市的灯饰工程、城市道路及景观照明应当采用高效节能灯具。
正向行为及其限定核对
-/
def check_4a43c0af6082_31 : Rule :=
  ⟨"城市的灯饰工程、城市道路及景观照明", .duty, none, "采用", "高效节能灯具"⟩
theorem rule_4a43c0af6082_31 (e : Evidence) :
    review check_4a43c0af6082_31 e = .fulfilled ∨ review check_4a43c0af6082_31 e = .exercised ∨
      review check_4a43c0af6082_31 e = .prohibited ↔ occurred check_4a43c0af6082_31 e :=
  event_iff check_4a43c0af6082_31 e
example : tests check_4a43c0af6082_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3d18d770bb0
原文节选
第三十四条（节选）　公共场所和餐饮、娱乐、宾馆、洗浴、洗车等服务性企业，应当采用节能、节水、节材和有利于保护环境的技术、设备和设施，
正向行为及其限定核对
-/
def check_4a43c0af6082_34 : Rule :=
  ⟨"公共场所和餐饮、娱乐、宾馆、洗浴、洗车等服务性企业，", .duty, none, "采用", "节能、节水、节材和有利于保护环境的技术、设备和设施"⟩
theorem rule_4a43c0af6082_34 (e : Evidence) :
    review check_4a43c0af6082_34 e = .fulfilled ∨ review check_4a43c0af6082_34 e = .exercised ∨
      review check_4a43c0af6082_34 e = .prohibited ↔ occurred check_4a43c0af6082_34 e :=
  event_iff check_4a43c0af6082_34 e
example : tests check_4a43c0af6082_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十四条（节选）　旅游经营者组织旅游活动应当尊重当地的风俗习惯、文化传统。
正向行为及其限定核对
-/
def check_00a1e21648f1_34 : Rule :=
  ⟨"旅游经营者组织旅游活动", .duty, none, "尊重", "当地的风俗习惯、文化传统"⟩
theorem rule_00a1e21648f1_34 (e : Evidence) :
    review check_00a1e21648f1_34 e = .fulfilled ∨ review check_00a1e21648f1_34 e = .exercised ∨
      review check_00a1e21648f1_34 e = .prohibited ↔ occurred check_00a1e21648f1_34 e :=
  event_iff check_00a1e21648f1_34 e
example : tests check_00a1e21648f1_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c34a05c3d36aa
原文节选
第三十六条（节选）　从事导游执业活动的人员，应当取得导游人员资格证和导游证。
正向行为及其限定核对
-/
def check_00a1e21648f1_36 : Rule :=
  ⟨"从事导游执业活动的人员，", .duty, none, "取得", "导游人员资格证和导游证"⟩
theorem rule_00a1e21648f1_36 (e : Evidence) :
    review check_00a1e21648f1_36 e = .fulfilled ∨ review check_00a1e21648f1_36 e = .exercised ∨
      review check_00a1e21648f1_36 e = .prohibited ↔ occurred check_00a1e21648f1_36 e :=
  event_iff check_00a1e21648f1_36 e
example : tests check_00a1e21648f1_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省气象条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b24937572ca5
原文节选
第十四条（节选）　建设单位新建、扩建、改建建设工程可能危害气象探测环境的，应当事先征得省气象主管机构同意，
正向行为及其限定核对
-/
def check_5b1655f14cd9_14 : Rule :=
  ⟨"建设单位新建、扩建、改建建设工程可能危害气象探测环境的，", .duty, (some "事先"), "征得", "省气象主管机构同意"⟩
theorem rule_5b1655f14cd9_14 (e : Evidence) :
    review check_5b1655f14cd9_14 e = .fulfilled ∨ review check_5b1655f14cd9_14 e = .exercised ∨
      review check_5b1655f14cd9_14 e = .prohibited ↔ occurred check_5b1655f14cd9_14 e :=
  event_iff check_5b1655f14cd9_14 e
example : tests check_5b1655f14cd9_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b24ba4577755
原文节选
第二十七条（节选）　经营者不得强迫消费者购买商品或者接受服务，
禁止行为与对象同案核对
-/
def check_f0d85173c229_27 : Rule :=
  ⟨"经营者", .ban, none, "强迫", "消费者购买商品或者接受服务"⟩
theorem rule_f0d85173c229_27 (e : Evidence) :
    review check_f0d85173c229_27 e = .fulfilled ∨ review check_f0d85173c229_27 e = .exercised ∨
      review check_f0d85173c229_27 e = .prohibited ↔ occurred check_f0d85173c229_27 e :=
  event_iff check_f0d85173c229_27 e
example : tests check_f0d85173c229_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省涉案财物价格认定条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddfd4730b062d
原文节选
第二十三条（节选）　价格认定机构办理涉案财物价格认定，不得收取任何费用，
禁止行为与对象同案核对
-/
def check_1aced5cf45ae_23 : Rule :=
  ⟨"价格认定机构办理涉案财物价格认定，", .ban, none, "收取", "任何费用"⟩
theorem rule_1aced5cf45ae_23 (e : Evidence) :
    review check_1aced5cf45ae_23 e = .fulfilled ∨ review check_1aced5cf45ae_23 e = .exercised ∨
      review check_1aced5cf45ae_23 e = .prohibited ↔ occurred check_1aced5cf45ae_23 e :=
  event_iff check_1aced5cf45ae_23 e
example : tests check_1aced5cf45ae_23 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第三条（节选）　电信设施属于公共基础设施，受法律保护，任何组织或者个人不得破坏电信设施，
禁止行为与对象同案核对
-/
def check_2b94c47f8c63_3 : Rule :=
  ⟨"电信设施属于公共基础设施，受法律保护，任何组织或者个人", .ban, none, "破坏", "电信设施"⟩
theorem rule_2b94c47f8c63_3 (e : Evidence) :
    review check_2b94c47f8c63_3 e = .fulfilled ∨ review check_2b94c47f8c63_3 e = .exercised ∨
      review check_2b94c47f8c63_3 e = .prohibited ↔ occurred check_2b94c47f8c63_3 e :=
  event_iff check_2b94c47f8c63_3 e
example : tests check_2b94c47f8c63_3 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182cee7da0182d3cdad100b86
原文节选
第十一条（节选）　建筑物内的电信管线和配线设施以及建设项目用地范围内的电信管道，应当纳入建设项目的设计文件，
正向行为及其限定核对
-/
def check_2b94c47f8c63_11 : Rule :=
  ⟨"建筑物内的电信管线和配线设施以及建设项目用地范围内的电信管道，", .duty, none, "纳入", "建设项目的设计文件"⟩
theorem rule_2b94c47f8c63_11 (e : Evidence) :
    review check_2b94c47f8c63_11 e = .fulfilled ∨ review check_2b94c47f8c63_11 e = .exercised ∨
      review check_2b94c47f8c63_11 e = .prohibited ↔ occurred check_2b94c47f8c63_11 e :=
  event_iff check_2b94c47f8c63_11 e
example : tests check_2b94c47f8c63_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十五条（节选）　流域内禁止建设高耗水、高污染工业项目，
禁止行为与对象同案核对
-/
def check_ae6cbba6408a_25 : Rule :=
  ⟨"流域内", .ban, none, "建设", "高耗水、高污染工业项目"⟩
theorem rule_ae6cbba6408a_25 (e : Evidence) :
    review check_ae6cbba6408a_25 e = .fulfilled ∨ review check_ae6cbba6408a_25 e = .exercised ∨
      review check_ae6cbba6408a_25 e = .prohibited ↔ occurred check_ae6cbba6408a_25 e :=
  event_iff check_ae6cbba6408a_25 e
example : tests check_ae6cbba6408a_25 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十六条（节选）　流域内城镇居民生活用水应当安装符合标准的节水器具，
正向行为及其限定核对
-/
def check_ae6cbba6408a_26 : Rule :=
  ⟨"流域内城镇居民生活用水", .duty, none, "安装", "符合标准的节水器具"⟩
theorem rule_ae6cbba6408a_26 (e : Evidence) :
    review check_ae6cbba6408a_26 e = .fulfilled ∨ review check_ae6cbba6408a_26 e = .exercised ∨
      review check_ae6cbba6408a_26 e = .prohibited ↔ occurred check_ae6cbba6408a_26 e :=
  event_iff check_ae6cbba6408a_26 e
example : tests check_ae6cbba6408a_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第三十三条（节选）　流域内因关井、退耕造成农民减产减收、失地、搬迁的，各级人民政府应当予以妥善安置和补偿，
正向行为及其限定核对
-/
def check_ae6cbba6408a_33 : Rule :=
  ⟨"流域内因关井、退耕造成农民减产减收、失地、搬迁的，各级人民政府", .duty, none, "予以", "妥善安置和补偿"⟩
theorem rule_ae6cbba6408a_33 (e : Evidence) :
    review check_ae6cbba6408a_33 e = .fulfilled ∨ review check_ae6cbba6408a_33 e = .exercised ∨
      review check_ae6cbba6408a_33 e = .prohibited ↔ occurred check_ae6cbba6408a_33 e :=
  event_iff check_ae6cbba6408a_33 e
example : tests check_ae6cbba6408a_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第三条（节选）　国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_1856cfe5cbc9_3 : Rule :=
  ⟨"国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_1856cfe5cbc9_3 (e : Evidence) :
    review check_1856cfe5cbc9_3 e = .fulfilled ∨ review check_1856cfe5cbc9_3 e = .exercised ∨
      review check_1856cfe5cbc9_3 e = .prohibited ↔ occurred check_1856cfe5cbc9_3 e :=
  event_iff check_1856cfe5cbc9_3 e
example : tests check_1856cfe5cbc9_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de01b462d0684
原文节选
第十五条（节选）　公共图书馆、科技馆、阅览室以及综合性文化服务中心等场所应当提供禁毒知识读物，
正向行为及其限定核对
-/
def check_1856cfe5cbc9_15 : Rule :=
  ⟨"公共图书馆、科技馆、阅览室以及综合性文化服务中心等场所", .duty, none, "提供", "禁毒知识读物"⟩
theorem rule_1856cfe5cbc9_15 (e : Evidence) :
    review check_1856cfe5cbc9_15 e = .fulfilled ∨ review check_1856cfe5cbc9_15 e = .exercised ∨
      review check_1856cfe5cbc9_15 e = .prohibited ↔ occurred check_1856cfe5cbc9_15 e :=
  event_iff check_1856cfe5cbc9_15 e
example : tests check_1856cfe5cbc9_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第二十一条（节选）　科技馆、博物馆、图书馆、文化馆、青少年科技活动中心等场馆应当利用各自优势开展科普宣传活动。
正向行为及其限定核对
-/
def check_2745e50a0608_21 : Rule :=
  ⟨"科技馆、博物馆、图书馆、文化馆、青少年科技活动中心等场馆", .duty, none, "利用", "各自优势开展科普宣传活动"⟩
theorem rule_2745e50a0608_21 (e : Evidence) :
    review check_2745e50a0608_21 e = .fulfilled ∨ review check_2745e50a0608_21 e = .exercised ∨
      review check_2745e50a0608_21 e = .prohibited ↔ occurred check_2745e50a0608_21 e :=
  event_iff check_2745e50a0608_21 e
example : tests check_2745e50a0608_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第十二条（节选）　省人民政府及其科技、教育、人社等部门应当优化基础研究体制机制，
正向行为及其限定核对
-/
def check_f2dfcc3c08bb_12 : Rule :=
  ⟨"省人民政府及其科技、教育、人社等部门", .duty, none, "优化", "基础研究体制机制"⟩
theorem rule_f2dfcc3c08bb_12 (e : Evidence) :
    review check_f2dfcc3c08bb_12 e = .fulfilled ∨ review check_f2dfcc3c08bb_12 e = .exercised ∨
      review check_f2dfcc3c08bb_12 e = .prohibited ↔ occurred check_f2dfcc3c08bb_12 e :=
  event_iff check_f2dfcc3c08bb_12 e
example : tests check_f2dfcc3c08bb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecf4642cac
原文节选
第十一条（节选）　心理咨询师从事心理咨询服务应当取得国家职业资格证书。
正向行为及其限定核对
-/
def check_306315bf40c7_11 : Rule :=
  ⟨"心理咨询师从事心理咨询服务", .duty, none, "取得", "国家职业资格证书"⟩
theorem rule_306315bf40c7_11 (e : Evidence) :
    review check_306315bf40c7_11 e = .fulfilled ∨ review check_306315bf40c7_11 e = .exercised ∨
      review check_306315bf40c7_11 e = .prohibited ↔ occurred check_306315bf40c7_11 e :=
  event_iff check_306315bf40c7_11 e
example : tests check_306315bf40c7_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b0463e6010863
原文节选
第十九条（节选）　报刊、广播、电视、互联网等媒体和通信运营商应当宣传红十字公益事业，
正向行为及其限定核对
-/
def check_1fd4b000f950_19 : Rule :=
  ⟨"报刊、广播、电视、互联网等媒体和通信运营商", .duty, none, "宣传", "红十字公益事业"⟩
theorem rule_1fd4b000f950_19 (e : Evidence) :
    review check_1fd4b000f950_19 e = .fulfilled ∨ review check_1fd4b000f950_19 e = .exercised ∨
      review check_1fd4b000f950_19 e = .prohibited ↔ occurred check_1fd4b000f950_19 e :=
  event_iff check_1fd4b000f950_19 e
example : tests check_1fd4b000f950_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188f18360fe5cda
原文节选
第三十九条（节选）　传承利用红色资源应当尊重历史史实，
正向行为及其限定核对
-/
def check_746700117999_39 : Rule :=
  ⟨"传承利用红色资源", .duty, none, "尊重", "历史史实"⟩
theorem rule_746700117999_39 (e : Evidence) :
    review check_746700117999_39 e = .fulfilled ∨ review check_746700117999_39 e = .exercised ∨
      review check_746700117999_39 e = .prohibited ↔ occurred check_746700117999_39 e :=
  event_iff check_746700117999_39 e
example : tests check_746700117999_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第三条（节选）　职业教育应当贯彻国家教育方针，
正向行为及其限定核对
-/
def check_19d7ba6ff740_3 : Rule :=
  ⟨"职业教育", .duty, none, "贯彻", "国家教育方针"⟩
theorem rule_19d7ba6ff740_3 (e : Evidence) :
    review check_19d7ba6ff740_3 e = .fulfilled ∨ review check_19d7ba6ff740_3 e = .exercised ∨
      review check_19d7ba6ff740_3 e = .prohibited ↔ occurred check_19d7ba6ff740_3 e :=
  event_iff check_19d7ba6ff740_3 e
example : tests check_19d7ba6ff740_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省职业教育发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d0de44d88
原文节选
第二十一条（节选）　从事国家及行业有特殊规定职业（工种）的人员，在取得毕业证书或者培训合格证书的同时，应当取得相应的职业资格证书。
正向行为及其限定核对
-/
def check_19d7ba6ff740_21 : Rule :=
  ⟨"从事国家及行业有特殊规定职业（工种）的人员，在取得毕业证书或者培训合格证书的同时，", .duty, none, "取得", "相应的职业资格证书"⟩
theorem rule_19d7ba6ff740_21 (e : Evidence) :
    review check_19d7ba6ff740_21 e = .fulfilled ∨ review check_19d7ba6ff740_21 e = .exercised ∨
      review check_19d7ba6ff740_21 e = .prohibited ↔ occurred check_19d7ba6ff740_21 e :=
  event_iff check_19d7ba6ff740_21 e
example : tests check_19d7ba6ff740_21 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省草原条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0420b8e6b4f91
原文节选
第十四条（节选）　在草原上种植牧草或者饲料作物，应当符合草原保护、建设、利用规划和技术规程。
正向行为及其限定核对
-/
def check_5b8b8f54d7cc_14 : Rule :=
  ⟨"在草原上种植牧草或者饲料作物，", .duty, none, "符合", "草原保护、建设、利用规划和技术规程"⟩
theorem rule_5b8b8f54d7cc_14 (e : Evidence) :
    review check_5b8b8f54d7cc_14 e = .fulfilled ∨ review check_5b8b8f54d7cc_14 e = .exercised ∨
      review check_5b8b8f54d7cc_14 e = .prohibited ↔ occurred check_5b8b8f54d7cc_14 e :=
  event_iff check_5b8b8f54d7cc_14 e
example : tests check_5b8b8f54d7cc_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第五条（节选）　从事计量器具的安装、改装，不得降低计量器具的质量、性能，
禁止行为与对象同案核对
-/
def check_93924bd2c634_5 : Rule :=
  ⟨"从事计量器具的安装、改装，", .ban, none, "降低", "计量器具的质量、性能"⟩
theorem rule_93924bd2c634_5 (e : Evidence) :
    review check_93924bd2c634_5 e = .fulfilled ∨ review check_93924bd2c634_5 e = .exercised ∨
      review check_93924bd2c634_5 e = .prohibited ↔ occurred check_93924bd2c634_5 e :=
  event_iff check_93924bd2c634_5 e
example : tests check_93924bd2c634_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018064d9414c060e
原文节选
第十二条（节选）　经营以量值结算的商品或者提供以计量收费的服务，应当使用符合国家和本省规定的计量器具，
正向行为及其限定核对
-/
def check_93924bd2c634_12 : Rule :=
  ⟨"经营以量值结算的商品或者提供以计量收费的服务，", .duty, none, "使用", "符合国家和本省规定的计量器具"⟩
theorem rule_93924bd2c634_12 (e : Evidence) :
    review check_93924bd2c634_12 e = .fulfilled ∨ review check_93924bd2c634_12 e = .exercised ∨
      review check_93924bd2c634_12 e = .prohibited ↔ occurred check_93924bd2c634_12 e :=
  event_iff check_93924bd2c634_12 e
example : tests check_93924bd2c634_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省长城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b632274f820f5
原文节选
第十八条（节选）　在长城保护范围和建设控制地带内，不得建设污染长城及其环境的设施，
禁止行为与对象同案核对
-/
def check_3652e865cf0c_18 : Rule :=
  ⟨"在长城保护范围和建设控制地带内，", .ban, none, "建设", "污染长城及其环境的设施"⟩
theorem rule_3652e865cf0c_18 (e : Evidence) :
    review check_3652e865cf0c_18 e = .fulfilled ∨ review check_3652e865cf0c_18 e = .exercised ∨
      review check_3652e865cf0c_18 e = .prohibited ↔ occurred check_3652e865cf0c_18 e :=
  event_iff check_3652e865cf0c_18 e
example : tests check_3652e865cf0c_18 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《甘肃省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98341018063b1cf205fa5
原文节选
第二十六条（节选）　接到报告的地震工作主管部门应当进行登记并及时组织调查核实。
正向行为及其限定核对
-/
def check_6f8d478bc6cb_26 : Rule :=
  ⟨"接到报告的地震工作主管部门", .duty, none, "进行", "登记并及时组织调查核实"⟩
theorem rule_6f8d478bc6cb_26 (e : Evidence) :
    review check_6f8d478bc6cb_26 e = .fulfilled ∨ review check_6f8d478bc6cb_26 e = .exercised ∨
      review check_6f8d478bc6cb_26 e = .prohibited ↔ occurred check_6f8d478bc6cb_26 e :=
  event_iff check_6f8d478bc6cb_26 e
example : tests check_6f8d478bc6cb_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128121bc952a7
原文节选
第四十二条（节选）　双方协商确定工资等事项应当符合国家和本省的相关规定，
正向行为及其限定核对
-/
def check_b260650b176f_42 : Rule :=
  ⟨"双方协商确定工资等事项", .duty, none, "符合", "国家和本省的相关规定"⟩
theorem rule_b260650b176f_42 (e : Evidence) :
    review check_b260650b176f_42 e = .fulfilled ∨ review check_b260650b176f_42 e = .exercised ∨
      review check_b260650b176f_42 e = .prohibited ↔ occurred check_b260650b176f_42 e :=
  event_iff check_b260650b176f_42 e
example : tests check_b260650b176f_42 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04210aeba0a51
原文节选
第十四条（节选）　编制风景名胜区规划，应当采用招标等公平竞争的方式选择具有相应资质等级的单位承担。
正向行为及其限定核对
-/
def check_32153ea0e1b6_14 : Rule :=
  ⟨"编制风景名胜区规划，", .duty, none, "采用", "招标等公平竞争的方式选择具有相应资质等级的单位承担"⟩
theorem rule_32153ea0e1b6_14 (e : Evidence) :
    review check_32153ea0e1b6_14 e = .fulfilled ∨ review check_32153ea0e1b6_14 e = .exercised ∨
      review check_32153ea0e1b6_14 e = .prohibited ↔ occurred check_32153ea0e1b6_14 e :=
  event_iff check_32153ea0e1b6_14 e
example : tests check_32153ea0e1b6_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第十六条（节选）　高标准农田建设项目应当统一规划布局、统一建设标准、统一组织实施、统一验收考核、统一上图入库，
正向行为及其限定核对
-/
def check_49d6357abb60_16 : Rule :=
  ⟨"高标准农田建设项目", .duty, (some "统一"), "规划", "布局、统一建设标准、统一组织实施、统一验收考核、统一上图入库"⟩
theorem rule_49d6357abb60_16 (e : Evidence) :
    review check_49d6357abb60_16 e = .fulfilled ∨ review check_49d6357abb60_16 e = .exercised ∨
      review check_49d6357abb60_16 e = .prohibited ↔ occurred check_49d6357abb60_16 e :=
  event_iff check_49d6357abb60_16 e
example : tests check_49d6357abb60_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十九条（节选）　管委会应当提高风景名胜区信息化管理水平，
正向行为及其限定核对
-/
def check_d24f97614274_19 : Rule :=
  ⟨"管委会", .duty, none, "提高", "风景名胜区信息化管理水平"⟩
theorem rule_d24f97614274_19 (e : Evidence) :
    review check_d24f97614274_19 e = .fulfilled ∨ review check_d24f97614274_19 e = .exercised ∨
      review check_d24f97614274_19 e = .prohibited ↔ occurred check_d24f97614274_19 e :=
  event_iff check_d24f97614274_19 e
example : tests check_d24f97614274_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
