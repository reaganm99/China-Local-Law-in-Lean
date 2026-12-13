import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《天津市产品质量监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbd219872877
原文节选
第五条（节选）　生产、销售的产品应当适应国际国内市场的需要，
正向行为及其限定核对
-/
def check_c412e2e5f2d1_5 : Rule :=
  ⟨"生产、销售的产品", .duty, none, "适应", "国际国内市场的需要"⟩
theorem rule_c412e2e5f2d1_5 (e : Evidence) :
    review check_c412e2e5f2d1_5 e = .fulfilled ∨ review check_c412e2e5f2d1_5 e = .exercised ∨
      review check_c412e2e5f2d1_5 e = .prohibited ↔ occurred check_c412e2e5f2d1_5 e :=
  event_iff check_c412e2e5f2d1_5 e
example : tests check_c412e2e5f2d1_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十五条（节选）　捐献意愿表达人的配偶、成年子女、父母应当尊重捐献意愿表达人的捐献意愿。
正向行为及其限定核对
-/
def check_d49b3a6daff5_15 : Rule :=
  ⟨"捐献意愿表达人的配偶、成年子女、父母", .duty, none, "尊重", "捐献意愿表达人的捐献意愿"⟩
theorem rule_d49b3a6daff5_15 (e : Evidence) :
    review check_d49b3a6daff5_15 e = .fulfilled ∨ review check_d49b3a6daff5_15 e = .exercised ∨
      review check_d49b3a6daff5_15 e = .prohibited ↔ occurred check_d49b3a6daff5_15 e :=
  event_iff check_d49b3a6daff5_15 e
example : tests check_d49b3a6daff5_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e351aca
原文节选
第二十三条（节选）　常务委员会可以委托有关专门委员会或者常务委员会有关工作机构，
可选行为及其限定核对
-/
def check_8b7fb74b7800_23 : Rule :=
  ⟨"常务委员会", .option, none, "委托", "有关专门委员会或者常务委员会有关工作机构"⟩
theorem rule_8b7fb74b7800_23 (e : Evidence) :
    review check_8b7fb74b7800_23 e = .fulfilled ∨ review check_8b7fb74b7800_23 e = .exercised ∨
      review check_8b7fb74b7800_23 e = .prohibited ↔ occurred check_8b7fb74b7800_23 e :=
  event_iff check_8b7fb74b7800_23 e
example : tests check_8b7fb74b7800_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十七条（节选）　市人民政府、市监察委员会、市高级人民法院或者市人民检察院应当贯彻落实市人大常委会的决议，
正向行为及其限定核对
-/
def check_9b878f7b56ad_27 : Rule :=
  ⟨"市人民政府、市监察委员会、市高级人民法院或者市人民检察院", .duty, none, "贯彻", "落实市人大常委会的决议"⟩
theorem rule_9b878f7b56ad_27 (e : Evidence) :
    review check_9b878f7b56ad_27 e = .fulfilled ∨ review check_9b878f7b56ad_27 e = .exercised ∨
      review check_9b878f7b56ad_27 e = .prohibited ↔ occurred check_9b878f7b56ad_27 e :=
  event_iff check_9b878f7b56ad_27 e
example : tests check_9b878f7b56ad_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四条（节选）　市人民代表大会议事必须维护宪法和法律的尊严，
正向行为及其限定核对
-/
def check_afc2181346ad_4 : Rule :=
  ⟨"市人民代表大会议事", .duty, none, "维护", "宪法和法律的尊严"⟩
theorem rule_afc2181346ad_4 (e : Evidence) :
    review check_afc2181346ad_4 e = .fulfilled ∨ review check_afc2181346ad_4 e = .exercised ∨
      review check_afc2181346ad_4 e = .prohibited ↔ occurred check_afc2181346ad_4 e :=
  event_iff check_afc2181346ad_4 e
example : tests check_afc2181346ad_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十条（节选）　工资集体协议草案，应当提交企业职工代表大会或者职工大会讨论审议。
正向行为及其限定核对
-/
def check_47fa301e08d2_20 : Rule :=
  ⟨"工资集体协议草案，", .duty, none, "提交", "企业职工代表大会或者职工大会讨论审议"⟩
theorem rule_47fa301e08d2_20 (e : Evidence) :
    review check_47fa301e08d2_20 e = .fulfilled ∨ review check_47fa301e08d2_20 e = .exercised ∨
      review check_47fa301e08d2_20 e = .prohibited ↔ occurred check_47fa301e08d2_20 e :=
  event_iff check_47fa301e08d2_20 e
example : tests check_47fa301e08d2_20 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十五条（节选）　双方协商确定工资等事项应当符合国家法律法规规定，
正向行为及其限定核对
-/
def check_47fa301e08d2_25 : Rule :=
  ⟨"双方协商确定工资等事项", .duty, none, "符合", "国家法律法规规定"⟩
theorem rule_47fa301e08d2_25 (e : Evidence) :
    review check_47fa301e08d2_25 e = .fulfilled ∨ review check_47fa301e08d2_25 e = .exercised ∨
      review check_47fa301e08d2_25 e = .prohibited ↔ occurred check_47fa301e08d2_25 e :=
  event_iff check_47fa301e08d2_25 e
example : tests check_47fa301e08d2_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第十九条（节选）　规划和自然资源等部门应当优化不动产登记办事流程，
正向行为及其限定核对
-/
def check_f1fa9058ea0b_19 : Rule :=
  ⟨"规划和自然资源等部门", .duty, none, "优化", "不动产登记办事流程"⟩
theorem rule_f1fa9058ea0b_19 (e : Evidence) :
    review check_f1fa9058ea0b_19 e = .fulfilled ∨ review check_f1fa9058ea0b_19 e = .exercised ∨
      review check_f1fa9058ea0b_19 e = .prohibited ↔ occurred check_f1fa9058ea0b_19 e :=
  event_iff check_f1fa9058ea0b_19 e
example : tests check_f1fa9058ea0b_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市供电用电条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a4be9b8036f
原文节选
第二十七条（节选）　大电力用户用电有多种性质、类别的，应当分别进行用电计量，
正向行为及其限定核对
-/
def check_1932c9dd51bc_27 : Rule :=
  ⟨"大电力用户用电有多种性质、类别的，", .duty, (some "分别"), "进行", "用电计量"⟩
theorem rule_1932c9dd51bc_27 (e : Evidence) :
    review check_1932c9dd51bc_27 e = .fulfilled ∨ review check_1932c9dd51bc_27 e = .exercised ∨
      review check_1932c9dd51bc_27 e = .prohibited ↔ occurred check_1932c9dd51bc_27 e :=
  event_iff check_1932c9dd51bc_27 e
example : tests check_1932c9dd51bc_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第二十六条（节选）　市和区县人民政府及其有关部门应当优化行政审批程序，
正向行为及其限定核对
-/
def check_40171d116b14_26 : Rule :=
  ⟨"市和区县人民政府及其有关部门", .duty, none, "优化", "行政审批程序"⟩
theorem rule_40171d116b14_26 (e : Evidence) :
    review check_40171d116b14_26 e = .fulfilled ∨ review check_40171d116b14_26 e = .exercised ∨
      review check_40171d116b14_26 e = .prohibited ↔ occurred check_40171d116b14_26 e :=
  event_iff check_40171d116b14_26 e
example : tests check_40171d116b14_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市促进天开高教科创园发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019111fc108e1bc2
原文节选
第五十一条（节选）　天开高教科创园核心区、各拓展区在规划建设、对外宣传、合作交流、形象展示中应当使用统一规范的标志标识，
正向行为及其限定核对
-/
def check_02801c824f6b_51 : Rule :=
  ⟨"天开高教科创园核心区、各拓展区在规划建设、对外宣传、合作交流、形象展示中", .duty, none, "使用", "统一规范的标志标识"⟩
theorem rule_02801c824f6b_51 (e : Evidence) :
    review check_02801c824f6b_51 e = .fulfilled ∨ review check_02801c824f6b_51 e = .exercised ∨
      review check_02801c824f6b_51 e = .prohibited ↔ occurred check_02801c824f6b_51 e :=
  event_iff check_02801c824f6b_51 e
example : tests check_02801c824f6b_51 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十九条（节选）　市和区人民政府应当鼓励设立各类科技成果转化专业服务机构，
正向行为及其限定核对
-/
def check_6fa23c517bf7_39 : Rule :=
  ⟨"市和区人民政府", .duty, none, "鼓励", "设立各类科技成果转化专业服务机构"⟩
theorem rule_6fa23c517bf7_39 (e : Evidence) :
    review check_6fa23c517bf7_39 e = .fulfilled ∨ review check_6fa23c517bf7_39 e = .exercised ∨
      review check_6fa23c517bf7_39 e = .prohibited ↔ occurred check_6fa23c517bf7_39 e :=
  event_iff check_6fa23c517bf7_39 e
example : tests check_6fa23c517bf7_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十条（节选）　本市居民应当自觉遵守文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德。
正向行为及其限定核对
-/
def check_11b3d906f18f_40 : Rule :=
  ⟨"本市居民", .duty, (some "自觉"), "遵守", "文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法的社会公德"⟩
theorem rule_11b3d906f18f_40 (e : Evidence) :
    review check_11b3d906f18f_40 e = .fulfilled ∨ review check_11b3d906f18f_40 e = .exercised ∨
      review check_11b3d906f18f_40 e = .prohibited ↔ occurred check_11b3d906f18f_40 e :=
  event_iff check_11b3d906f18f_40 e
example : tests check_11b3d906f18f_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第四十一条（节选）　本市居民应当自觉遵守市民文明公约和行为守则、居民公约、村规民约及其他有关行为规范，
正向行为及其限定核对
-/
def check_11b3d906f18f_41 : Rule :=
  ⟨"本市居民", .duty, (some "自觉"), "遵守", "市民文明公约和行为守则、居民公约、村规民约及其他有关行为规范"⟩
theorem rule_11b3d906f18f_41 (e : Evidence) :
    review check_11b3d906f18f_41 e = .fulfilled ∨ review check_11b3d906f18f_41 e = .exercised ∨
      review check_11b3d906f18f_41 e = .prohibited ↔ occurred check_11b3d906f18f_41 e :=
  event_iff check_11b3d906f18f_41 e
example : tests check_11b3d906f18f_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6fd7f07d3
原文节选
第七条（节选）　对在公园事业发展中做出显著成绩的单位、组织和个人，市和区、县人民政府应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_f36e820925ef_7 : Rule :=
  ⟨"对在公园事业发展中做出显著成绩的单位、组织和个人，市和区、县人民政府", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_f36e820925ef_7 (e : Evidence) :
    review check_f36e820925ef_7 e = .fulfilled ∨ review check_f36e820925ef_7 e = .exercised ∨
      review check_f36e820925ef_7 e = .prohibited ↔ occurred check_f36e820925ef_7 e :=
  event_iff check_f36e820925ef_7 e
example : tests check_f36e820925ef_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第三十六条（节选）　农民专业合作社应当实行财务公开，
正向行为及其限定核对
-/
def check_d0155772349b_36 : Rule :=
  ⟨"农民专业合作社", .duty, none, "实行", "财务公开"⟩
theorem rule_d0155772349b_36 (e : Evidence) :
    review check_d0155772349b_36 e = .fulfilled ∨ review check_d0155772349b_36 e = .exercised ∨
      review check_d0155772349b_36 e = .prohibited ↔ occurred check_d0155772349b_36 e :=
  event_iff check_d0155772349b_36 e
example : tests check_d0155772349b_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十四条（节选）　听证会应当保证各种观点的陈述人有平等的发言机会。
正向行为及其限定核对
-/
def check_e57897d929e7_14 : Rule :=
  ⟨"听证会", .duty, none, "保证", "各种观点的陈述人有平等的发言机会"⟩
theorem rule_e57897d929e7_14 (e : Evidence) :
    review check_e57897d929e7_14 e = .fulfilled ∨ review check_e57897d929e7_14 e = .exercised ∨
      review check_e57897d929e7_14 e = .prohibited ↔ occurred check_e57897d929e7_14 e :=
  event_iff check_e57897d929e7_14 e
example : tests check_e57897d929e7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十九条（节选）　区人大常委会召开常委会会议，应当安排人大街道工委主任或者副主任列席。
正向行为及其限定核对
-/
def check_ce5d489fbbe3_19 : Rule :=
  ⟨"区人大常委会召开常委会会议，", .duty, none, "安排", "人大街道工委主任或者副主任列席"⟩
theorem rule_ce5d489fbbe3_19 (e : Evidence) :
    review check_ce5d489fbbe3_19 e = .fulfilled ∨ review check_ce5d489fbbe3_19 e = .exercised ∨
      review check_ce5d489fbbe3_19 e = .prohibited ↔ occurred check_ce5d489fbbe3_19 e :=
  event_iff check_ce5d489fbbe3_19 e
example : tests check_ce5d489fbbe3_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第二十二条（节选）　人大街道工委的工作经费应当纳入区级财政预算予以保障。
正向行为及其限定核对
-/
def check_ce5d489fbbe3_22 : Rule :=
  ⟨"人大街道工委的工作经费", .duty, none, "纳入", "区级财政预算予以保障"⟩
theorem rule_ce5d489fbbe3_22 (e : Evidence) :
    review check_ce5d489fbbe3_22 e = .fulfilled ∨ review check_ce5d489fbbe3_22 e = .exercised ∨
      review check_ce5d489fbbe3_22 e = .prohibited ↔ occurred check_ce5d489fbbe3_22 e :=
  event_iff check_ce5d489fbbe3_22 e
example : tests check_ce5d489fbbe3_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五条（节选）　区和乡、民族乡、镇人民代表大会代表应当具有广泛的代表性，
正向行为及其限定核对
-/
def check_6c08b68ed8d9_5 : Rule :=
  ⟨"区和乡、民族乡、镇人民代表大会代表", .duty, none, "具有", "广泛的代表性"⟩
theorem rule_6c08b68ed8d9_5 (e : Evidence) :
    review check_6c08b68ed8d9_5 e = .fulfilled ∨ review check_6c08b68ed8d9_5 e = .exercised ∨
      review check_6c08b68ed8d9_5 e = .prohibited ↔ occurred check_6c08b68ed8d9_5 e :=
  event_iff check_6c08b68ed8d9_5 e
example : tests check_6c08b68ed8d9_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十三条（节选）　华侨投资设立的企业可以依法参加政府采购，
可选行为及其限定核对
-/
def check_afcb3a1cbe7d_23 : Rule :=
  ⟨"华侨投资设立的企业", .option, (some "依法"), "参加", "政府采购"⟩
theorem rule_afcb3a1cbe7d_23 (e : Evidence) :
    review check_afcb3a1cbe7d_23 e = .fulfilled ∨ review check_afcb3a1cbe7d_23 e = .exercised ∨
      review check_afcb3a1cbe7d_23 e = .prohibited ↔ occurred check_afcb3a1cbe7d_23 e :=
  event_iff check_afcb3a1cbe7d_23 e
example : tests check_afcb3a1cbe7d_23 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十二条（节选）　在历史风貌建筑和历史风貌建筑区的周边建设控制范围内，新建、扩建、改建建筑物或者构筑物的，应当符合保护规划的要求，
正向行为及其限定核对
-/
def check_69180cb24895_22 : Rule :=
  ⟨"在历史风貌建筑和历史风貌建筑区的周边建设控制范围内，新建、扩建、改建建筑物或者构筑物的，", .duty, none, "符合", "保护规划的要求"⟩
theorem rule_69180cb24895_22 (e : Evidence) :
    review check_69180cb24895_22 e = .fulfilled ∨ review check_69180cb24895_22 e = .exercised ∨
      review check_69180cb24895_22 e = .prohibited ↔ occurred check_69180cb24895_22 e :=
  event_iff check_69180cb24895_22 e
example : tests check_69180cb24895_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第二十五条（节选）　修缮和装饰装修历史风貌建筑应当符合有关技术规范、质量标准和保护图则要求，
正向行为及其限定核对
-/
def check_69180cb24895_25 : Rule :=
  ⟨"修缮和装饰装修历史风貌建筑", .duty, none, "符合", "有关技术规范、质量标准和保护图则要求"⟩
theorem rule_69180cb24895_25 (e : Evidence) :
    review check_69180cb24895_25 e = .fulfilled ∨ review check_69180cb24895_25 e = .exercised ∨
      review check_69180cb24895_25 e = .prohibited ↔ occurred check_69180cb24895_25 e :=
  event_iff check_69180cb24895_25 e
example : tests check_69180cb24895_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市商品房管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef80c3e4d2dd4
原文节选
第五条（节选）　房地产开发企业开发建设商品房，应当依法取得开发资质，
正向行为及其限定核对
-/
def check_9e9379235293_5 : Rule :=
  ⟨"房地产开发企业开发建设商品房，", .duty, (some "依法"), "取得", "开发资质"⟩
theorem rule_9e9379235293_5 (e : Evidence) :
    review check_9e9379235293_5 e = .fulfilled ∨ review check_9e9379235293_5 e = .exercised ∨
      review check_9e9379235293_5 e = .prohibited ↔ occurred check_9e9379235293_5 e :=
  event_iff check_9e9379235293_5 e
example : tests check_9e9379235293_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第七条（节选）　图书、报刊出版单位应当具备法人条件，
正向行为及其限定核对
-/
def check_b45572ad6059_7 : Rule :=
  ⟨"图书、报刊出版单位", .duty, none, "具备", "法人条件"⟩
theorem rule_b45572ad6059_7 (e : Evidence) :
    review check_b45572ad6059_7 e = .fulfilled ∨ review check_b45572ad6059_7 e = .exercised ∨
      review check_b45572ad6059_7 e = .prohibited ↔ occurred check_b45572ad6059_7 e :=
  event_iff check_b45572ad6059_7 e
example : tests check_b45572ad6059_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第二十七条（节选）　设立图书、报刊批发企业或者其他单位从事图书、报刊批发业务，应当符合本市出版物发行网点设置规划，
正向行为及其限定核对
-/
def check_b45572ad6059_27 : Rule :=
  ⟨"设立图书、报刊批发企业或者其他单位从事图书、报刊批发业务，", .duty, none, "符合", "本市出版物发行网点设置规划"⟩
theorem rule_b45572ad6059_27 (e : Evidence) :
    review check_b45572ad6059_27 e = .fulfilled ∨ review check_b45572ad6059_27 e = .exercised ∨
      review check_b45572ad6059_27 e = .prohibited ↔ occurred check_b45572ad6059_27 e :=
  event_iff check_b45572ad6059_27 e
example : tests check_b45572ad6059_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十七条（节选）　禁止违背农村村民意愿强制流转宅基地，
禁止行为与对象同案核对
-/
def check_a4b35057b5bb_57 : Rule :=
  ⟨"", .ban, none, "违背", "农村村民意愿强制流转宅基地"⟩
theorem rule_a4b35057b5bb_57 (e : Evidence) :
    review check_a4b35057b5bb_57 e = .fulfilled ∨ review check_a4b35057b5bb_57 e = .exercised ∨
      review check_a4b35057b5bb_57 e = .prohibited ↔ occurred check_a4b35057b5bb_57 e :=
  event_iff check_a4b35057b5bb_57 e
example : tests check_a4b35057b5bb_57 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第四十条（节选）　地下建设项目开工验线、规划验收，建设单位应当委托具有相应资质的测绘单位分别出具规划放线测量技术报告和竣工测量技术报告。
正向行为及其限定核对
-/
def check_d03b7849f840_40 : Rule :=
  ⟨"地下建设项目开工验线、规划验收，建设单位", .duty, none, "委托", "具有相应资质的测绘单位分别出具规划放线测量技术报告和竣工测量技术报告"⟩
theorem rule_d03b7849f840_40 (e : Evidence) :
    review check_d03b7849f840_40 e = .fulfilled ∨ review check_d03b7849f840_40 e = .exercised ∨
      review check_d03b7849f840_40 e = .prohibited ↔ occurred check_d03b7849f840_40 e :=
  event_iff check_d03b7849f840_40 e
example : tests check_d03b7849f840_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四条（节选）　制定地方性法规应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_2f5eb3d9452c_4 : Rule :=
  ⟨"制定地方性法规", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_2f5eb3d9452c_4 (e : Evidence) :
    review check_2f5eb3d9452c_4 e = .fulfilled ∨ review check_2f5eb3d9452c_4 e = .exercised ∨
      review check_2f5eb3d9452c_4 e = .prohibited ↔ occurred check_2f5eb3d9452c_4 e :=
  event_iff check_2f5eb3d9452c_4 e
example : tests check_2f5eb3d9452c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五条（节选）　制定地方性法规应当体现人民的意志，
正向行为及其限定核对
-/
def check_2f5eb3d9452c_5 : Rule :=
  ⟨"制定地方性法规", .duty, none, "体现", "人民的意志"⟩
theorem rule_2f5eb3d9452c_5 (e : Evidence) :
    review check_2f5eb3d9452c_5 e = .fulfilled ∨ review check_2f5eb3d9452c_5 e = .exercised ∨
      review check_2f5eb3d9452c_5 e = .prohibited ↔ occurred check_2f5eb3d9452c_5 e :=
  event_iff check_2f5eb3d9452c_5 e
example : tests check_2f5eb3d9452c_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六条（节选）　制定地方性法规应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_2f5eb3d9452c_6 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_2f5eb3d9452c_6 (e : Evidence) :
    review check_2f5eb3d9452c_6 e = .fulfilled ∨ review check_2f5eb3d9452c_6 e = .exercised ∨
      review check_2f5eb3d9452c_6 e = .prohibited ↔ occurred check_2f5eb3d9452c_6 e :=
  event_iff check_2f5eb3d9452c_6 e
example : tests check_2f5eb3d9452c_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第八条（节选）　制定地方性法规应当适应改革需要，
正向行为及其限定核对
-/
def check_2f5eb3d9452c_8 : Rule :=
  ⟨"制定地方性法规", .duty, none, "适应", "改革需要"⟩
theorem rule_2f5eb3d9452c_8 (e : Evidence) :
    review check_2f5eb3d9452c_8 e = .fulfilled ∨ review check_2f5eb3d9452c_8 e = .exercised ∨
      review check_2f5eb3d9452c_8 e = .prohibited ↔ occurred check_2f5eb3d9452c_8 e :=
  event_iff check_2f5eb3d9452c_8 e
example : tests check_2f5eb3d9452c_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十六条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_2f5eb3d9452c_56 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_2f5eb3d9452c_56 (e : Evidence) :
    review check_2f5eb3d9452c_56 e = .fulfilled ∨ review check_2f5eb3d9452c_56 e = .exercised ∨
      review check_2f5eb3d9452c_56 e = .prohibited ↔ occurred check_2f5eb3d9452c_56 e :=
  event_iff check_2f5eb3d9452c_56 e
example : tests check_2f5eb3d9452c_56 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第十二条（节选）　编制城乡规划，应当具备勘察、测绘、地震、水文、环境等基础资料。
正向行为及其限定核对
-/
def check_c2f1437f4504_12 : Rule :=
  ⟨"编制城乡规划，", .duty, none, "具备", "勘察、测绘、地震、水文、环境等基础资料"⟩
theorem rule_c2f1437f4504_12 (e : Evidence) :
    review check_c2f1437f4504_12 e = .fulfilled ∨ review check_c2f1437f4504_12 e = .exercised ∨
      review check_c2f1437f4504_12 e = .prohibited ↔ occurred check_c2f1437f4504_12 e :=
  event_iff check_c2f1437f4504_12 e
example : tests check_c2f1437f4504_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebac83c216a7f
原文节选
第三十五条（节选）　周边建设项目的建筑高度、建筑体量应当予以严格控制，
正向行为及其限定核对
-/
def check_c2f1437f4504_35 : Rule :=
  ⟨"周边建设项目的建筑高度、建筑体量", .duty, none, "予以", "严格控制"⟩
theorem rule_c2f1437f4504_35 (e : Evidence) :
    review check_c2f1437f4504_35 e = .fulfilled ∨ review check_c2f1437f4504_35 e = .exercised ∨
      review check_c2f1437f4504_35 e = .prohibited ↔ occurred check_c2f1437f4504_35 e :=
  event_iff check_c2f1437f4504_35 e
example : tests check_c2f1437f4504_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第十二条（节选）　地下城市供水设施竣工后，施工单位应当进行竣工测量，
正向行为及其限定核对
-/
def check_bbd99c4fbf77_12 : Rule :=
  ⟨"地下城市供水设施竣工后，施工单位", .duty, none, "进行", "竣工测量"⟩
theorem rule_bbd99c4fbf77_12 (e : Evidence) :
    review check_bbd99c4fbf77_12 e = .fulfilled ∨ review check_bbd99c4fbf77_12 e = .exercised ∨
      review check_bbd99c4fbf77_12 e = .prohibited ↔ occurred check_bbd99c4fbf77_12 e :=
  event_iff check_bbd99c4fbf77_12 e
example : tests check_bbd99c4fbf77_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
原文节选
第十九条（节选）　供水企业应当安装检定合格的计量结算水表。
正向行为及其限定核对
-/
def check_bbd99c4fbf77_19 : Rule :=
  ⟨"供水企业", .duty, none, "安装", "检定合格的计量结算水表"⟩
theorem rule_bbd99c4fbf77_19 (e : Evidence) :
    review check_bbd99c4fbf77_19 e = .fulfilled ∨ review check_bbd99c4fbf77_19 e = .exercised ∨
      review check_bbd99c4fbf77_19 e = .prohibited ↔ occurred check_bbd99c4fbf77_19 e :=
  event_iff check_bbd99c4fbf77_19 e
example : tests check_bbd99c4fbf77_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第七条（节选）　城市道路的新建、改建、扩建，应当纳入城市总体规划以及国民经济和社会发展年度计划。
正向行为及其限定核对
-/
def check_8bb03f697d33_7 : Rule :=
  ⟨"城市道路的新建、改建、扩建，", .duty, none, "纳入", "城市总体规划以及国民经济和社会发展年度计划"⟩
theorem rule_8bb03f697d33_7 (e : Evidence) :
    review check_8bb03f697d33_7 e = .fulfilled ∨ review check_8bb03f697d33_7 e = .exercised ∨
      review check_8bb03f697d33_7 e = .prohibited ↔ occurred check_8bb03f697d33_7 e :=
  event_iff check_8bb03f697d33_7 e
example : tests check_8bb03f697d33_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市城镇排水和再生水利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1a9db5470a
原文节选
第五十条（节选）　从事城镇道路改造、轨道交通建设等，建设单位和设施维护运营单位应当共同做好工程施工范围内城镇排水设施、污水处理设施、再生水利用设施的保护、维护工作。
正向行为及其限定核对
-/
def check_4973dc53ebc4_50 : Rule :=
  ⟨"从事城镇道路改造、轨道交通建设等，建设单位和设施维护运营单位", .duty, (some "共同"), "做好", "工程施工范围内城镇排水设施、污水处理设施、再生水利用设施的保护、维护工作"⟩
theorem rule_4973dc53ebc4_50 (e : Evidence) :
    review check_4973dc53ebc4_50 e = .fulfilled ∨ review check_4973dc53ebc4_50 e = .exercised ∨
      review check_4973dc53ebc4_50 e = .prohibited ↔ occurred check_4973dc53ebc4_50 e :=
  event_iff check_4973dc53ebc4_50 e
example : tests check_4973dc53ebc4_50 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第四条（节选）　学前教育应当贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_14e681cbdce0_4 : Rule :=
  ⟨"学前教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_14e681cbdce0_4 (e : Evidence) :
    review check_14e681cbdce0_4 e = .fulfilled ∨ review check_14e681cbdce0_4 e = .exercised ∨
      review check_14e681cbdce0_4 e = .prohibited ↔ occurred check_14e681cbdce0_4 e :=
  event_iff check_14e681cbdce0_4 e
example : tests check_14e681cbdce0_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753099f8ed03b8
原文节选
第二十二条（节选）　幼儿园园长、教师、保育员以及保健员、炊管人员等工作人员，应当具备国家和本市规定的任职条件。
正向行为及其限定核对
-/
def check_14e681cbdce0_22 : Rule :=
  ⟨"幼儿园园长、教师、保育员以及保健员、炊管人员等工作人员，", .duty, none, "具备", "国家和本市规定的任职条件"⟩
theorem rule_14e681cbdce0_22 (e : Evidence) :
    review check_14e681cbdce0_22 e = .fulfilled ∨ review check_14e681cbdce0_22 e = .exercised ∨
      review check_14e681cbdce0_22 e = .prohibited ↔ occurred check_14e681cbdce0_22 e :=
  event_iff check_14e681cbdce0_22 e
example : tests check_14e681cbdce0_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第三十三条（节选）　住房城乡建设行政部门应当加强对学校及其周边新建工程施工安全的监督管理，
正向行为及其限定核对
-/
def check_3812ede41d41_33 : Rule :=
  ⟨"住房城乡建设行政部门", .duty, none, "加强", "对学校及其周边新建工程施工安全的监督管理"⟩
theorem rule_3812ede41d41_33 (e : Evidence) :
    review check_3812ede41d41_33 e = .fulfilled ∨ review check_3812ede41d41_33 e = .exercised ∨
      review check_3812ede41d41_33 e = .prohibited ↔ occurred check_3812ede41d41_33 e :=
  event_iff check_3812ede41d41_33 e
example : tests check_3812ede41d41_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第十八条（节选）　生产经营单位的决策机构、主要负责人或者个人经营的投资人应当保证安全生产条件所必需的资金投入，
正向行为及其限定核对
-/
def check_7628bfb9f148_18 : Rule :=
  ⟨"生产经营单位的决策机构、主要负责人或者个人经营的投资人", .duty, none, "保证", "安全生产条件所必需的资金投入"⟩
theorem rule_7628bfb9f148_18 (e : Evidence) :
    review check_7628bfb9f148_18 e = .fulfilled ∨ review check_7628bfb9f148_18 e = .exercised ∨
      review check_7628bfb9f148_18 e = .prohibited ↔ occurred check_7628bfb9f148_18 e :=
  event_iff check_7628bfb9f148_18 e
example : tests check_7628bfb9f148_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第五条（节选）　其他组织或者个人在对外经济、文化等合作、交流活动中不得接受附加的宗教条件。
禁止行为与对象同案核对
-/
def check_8b3b780d39d7_5 : Rule :=
  ⟨"其他组织或者个人在对外经济、文化等合作、交流活动中", .ban, none, "接受", "附加的宗教条件"⟩
theorem rule_8b3b780d39d7_5 (e : Evidence) :
    review check_8b3b780d39d7_5 e = .fulfilled ∨ review check_8b3b780d39d7_5 e = .exercised ∨
      review check_8b3b780d39d7_5 e = .prohibited ↔ occurred check_8b3b780d39d7_5 e :=
  event_iff check_8b3b780d39d7_5 e
example : tests check_8b3b780d39d7_5 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第五条（节选）　义务教育必须贯彻国家的教育方针，
正向行为及其限定核对
-/
def check_a5d0d9d206bc_5 : Rule :=
  ⟨"义务教育", .duty, none, "贯彻", "国家的教育方针"⟩
theorem rule_a5d0d9d206bc_5 (e : Evidence) :
    review check_a5d0d9d206bc_5 e = .fulfilled ∨ review check_a5d0d9d206bc_5 e = .exercised ∨
      review check_a5d0d9d206bc_5 e = .prohibited ↔ occurred check_a5d0d9d206bc_5 e :=
  event_iff check_a5d0d9d206bc_5 e
example : tests check_a5d0d9d206bc_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十九条（节选）　代表的活动经费，应当列入本级财政预算予以保障，
正向行为及其限定核对
-/
def check_05ecc0f8c64e_39 : Rule :=
  ⟨"代表的活动经费，", .duty, none, "列入", "本级财政预算予以保障"⟩
theorem rule_05ecc0f8c64e_39 (e : Evidence) :
    review check_05ecc0f8c64e_39 e = .fulfilled ∨ review check_05ecc0f8c64e_39 e = .exercised ∨
      review check_05ecc0f8c64e_39 e = .prohibited ↔ occurred check_05ecc0f8c64e_39 e :=
  event_iff check_05ecc0f8c64e_39 e
example : tests check_05ecc0f8c64e_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第十八条（节选）　重大农业技术的推广应当列入市和区相关发展规划、计划，
正向行为及其限定核对
-/
def check_dbe5e9489fa4_18 : Rule :=
  ⟨"重大农业技术的推广", .duty, none, "列入", "市和区相关发展规划、计划"⟩
theorem rule_dbe5e9489fa4_18 (e : Evidence) :
    review check_dbe5e9489fa4_18 e = .fulfilled ∨ review check_dbe5e9489fa4_18 e = .exercised ∨
      review check_dbe5e9489fa4_18 e = .prohibited ↔ occurred check_dbe5e9489fa4_18 e :=
  event_iff check_dbe5e9489fa4_18 e
example : tests check_dbe5e9489fa4_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第四条（节选）　村民委员会提请村民会议或者村民代表会议讨论决定本村重大事项，应当事先提交村党组织讨论。
正向行为及其限定核对
-/
def check_0cb8576f97a7_4 : Rule :=
  ⟨"村民委员会提请村民会议或者村民代表会议讨论决定本村重大事项，", .duty, (some "事先"), "提交", "村党组织讨论"⟩
theorem rule_0cb8576f97a7_4 (e : Evidence) :
    review check_0cb8576f97a7_4 e = .fulfilled ∨ review check_0cb8576f97a7_4 e = .exercised ∨
      review check_0cb8576f97a7_4 e = .prohibited ↔ occurred check_0cb8576f97a7_4 e :=
  event_iff check_0cb8576f97a7_4 e
example : tests check_0cb8576f97a7_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十三条（节选）　人工商品林的采伐限额不得用于采伐其他林木，
禁止行为与对象同案核对
-/
def check_2e2c415bb730_33 : Rule :=
  ⟨"人工商品林的采伐限额", .ban, none, "用于", "采伐其他林木"⟩
theorem rule_2e2c415bb730_33 (e : Evidence) :
    review check_2e2c415bb730_33 e = .fulfilled ∨ review check_2e2c415bb730_33 e = .exercised ∨
      review check_2e2c415bb730_33 e = .prohibited ↔ occurred check_2e2c415bb730_33 e :=
  event_iff check_2e2c415bb730_33 e
example : tests check_2e2c415bb730_33 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十六条（节选）　人工商品林的采伐不得影响生态环境和水土保持，
禁止行为与对象同案核对
-/
def check_2e2c415bb730_36 : Rule :=
  ⟨"人工商品林的采伐", .ban, none, "影响", "生态环境和水土保持"⟩
theorem rule_2e2c415bb730_36 (e : Evidence) :
    review check_2e2c415bb730_36 e = .fulfilled ∨ review check_2e2c415bb730_36 e = .exercised ∨
      review check_2e2c415bb730_36 e = .prohibited ↔ occurred check_2e2c415bb730_36 e :=
  event_iff check_2e2c415bb730_36 e
example : tests check_2e2c415bb730_36 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a4a37f5265e
原文节选
第二十五条（节选）　开采矿藏和建设地下工程，因疏干排水导致地下水水位下降、水源枯竭、地面沉降或者地面塌陷，采矿单位或者建设单位应当采取补救措施；
正向行为及其限定核对
-/
def check_47bcc89184c6_25 : Rule :=
  ⟨"开采矿藏和建设地下工程，因疏干排水导致地下水水位下降、水源枯竭、地面沉降或者地面塌陷，采矿单位或者建设单位", .duty, none, "采取", "补救措施"⟩
theorem rule_47bcc89184c6_25 (e : Evidence) :
    review check_47bcc89184c6_25 e = .fulfilled ∨ review check_47bcc89184c6_25 e = .exercised ∨
      review check_47bcc89184c6_25 e = .prohibited ↔ occurred check_47bcc89184c6_25 e :=
  event_iff check_47bcc89184c6_25 e
example : tests check_47bcc89184c6_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十一条（节选）　种子生产经营者销售的种子应当符合国家或者行业标准，
正向行为及其限定核对
-/
def check_cde4d7109e23_31 : Rule :=
  ⟨"种子生产经营者销售的种子", .duty, none, "符合", "国家或者行业标准"⟩
theorem rule_cde4d7109e23_31 (e : Evidence) :
    review check_cde4d7109e23_31 e = .fulfilled ∨ review check_cde4d7109e23_31 e = .exercised ∨
      review check_cde4d7109e23_31 e = .prohibited ↔ occurred check_cde4d7109e23_31 e :=
  event_iff check_cde4d7109e23_31 e
example : tests check_cde4d7109e23_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第三十一条（节选）　对审计决定执行情况、移送处理落实情况和审计报告、专项审计调查报告的整改落实情况，审计机关应当进行督促和检查。
正向行为及其限定核对
-/
def check_6a4c89ac941f_31 : Rule :=
  ⟨"对审计决定执行情况、移送处理落实情况和审计报告、专项审计调查报告的整改落实情况，审计机关", .duty, none, "进行", "督促和检查"⟩
theorem rule_6a4c89ac941f_31 (e : Evidence) :
    review check_6a4c89ac941f_31 e = .fulfilled ∨ review check_6a4c89ac941f_31 e = .exercised ∨
      review check_6a4c89ac941f_31 e = .prohibited ↔ occurred check_6a4c89ac941f_31 e :=
  event_iff check_6a4c89ac941f_31 e
example : tests check_6a4c89ac941f_31 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第五条（节选）　对在经营管理、优质服务、拾金不昧、助人为乐、救死扶伤、见义勇为等方面成绩显著的客运出租汽车经营者及其从业人员，以及对协助实施本条例做出突出贡献的单位和个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_1dfc1a041c05_5 : Rule :=
  ⟨"对在经营管理、优质服务、拾金不昧、助人为乐、救死扶伤、见义勇为等方面成绩显著的客运出租汽车经营者及其从业人员，以及对协助实施本条例做出突出贡献的单位和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_1dfc1a041c05_5 (e : Evidence) :
    review check_1dfc1a041c05_5 e = .fulfilled ∨ review check_1dfc1a041c05_5 e = .exercised ∨
      review check_1dfc1a041c05_5 e = .prohibited ↔ occurred check_1dfc1a041c05_5 e :=
  event_iff check_1dfc1a041c05_5 e
example : tests check_1dfc1a041c05_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0dae3f3386
原文节选
第十九条（节选）　经营客运出租汽车业务应当使用税务部门监制的客运出租汽车专用发票，
正向行为及其限定核对
-/
def check_1dfc1a041c05_19 : Rule :=
  ⟨"经营客运出租汽车业务", .duty, none, "使用", "税务部门监制的客运出租汽车专用发票"⟩
theorem rule_1dfc1a041c05_19 (e : Evidence) :
    review check_1dfc1a041c05_19 e = .fulfilled ∨ review check_1dfc1a041c05_19 e = .exercised ∨
      review check_1dfc1a041c05_19 e = .prohibited ↔ occurred check_1dfc1a041c05_19 e :=
  event_iff check_1dfc1a041c05_19 e
example : tests check_1dfc1a041c05_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第八条（节选）　本市各级国家机关应当保障少数民族参与管理国家事务的权利，
正向行为及其限定核对
-/
def check_ff8bfe264e50_8 : Rule :=
  ⟨"本市各级国家机关", .duty, none, "保障", "少数民族参与管理国家事务的权利"⟩
theorem rule_ff8bfe264e50_8 (e : Evidence) :
    review check_ff8bfe264e50_8 e = .fulfilled ∨ review check_ff8bfe264e50_8 e = .exercised ∨
      review check_ff8bfe264e50_8 e = .prohibited ↔ occurred check_ff8bfe264e50_8 e :=
  event_iff check_ff8bfe264e50_8 e
example : tests check_ff8bfe264e50_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市少数民族权益保障规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78e4f1688
原文节选
第十六条（节选）　报刊、电视、广播等媒体，影视、戏剧、曲艺等文艺创作和各类出版物，应当尊重少数民族风俗习惯、宗教信仰和民族感情。
正向行为及其限定核对
-/
def check_ff8bfe264e50_16 : Rule :=
  ⟨"报刊、电视、广播等媒体，影视、戏剧、曲艺等文艺创作和各类出版物，", .duty, none, "尊重", "少数民族风俗习惯、宗教信仰和民族感情"⟩
theorem rule_ff8bfe264e50_16 (e : Evidence) :
    review check_ff8bfe264e50_16 e = .fulfilled ∨ review check_ff8bfe264e50_16 e = .exercised ∨
      review check_ff8bfe264e50_16 e = .prohibited ↔ occurred check_ff8bfe264e50_16 e :=
  event_iff check_ff8bfe264e50_16 e
example : tests check_ff8bfe264e50_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第六条（节选）　建设单位投资建设工程项目，应当具有相应的资金来源，
正向行为及其限定核对
-/
def check_11269947277d_6 : Rule :=
  ⟨"建设单位投资建设工程项目，", .duty, none, "具有", "相应的资金来源"⟩
theorem rule_11269947277d_6 (e : Evidence) :
    review check_11269947277d_6 e = .fulfilled ∨ review check_11269947277d_6 e = .exercised ∨
      review check_11269947277d_6 e = .prohibited ↔ occurred check_11269947277d_6 e :=
  event_iff check_11269947277d_6 e
example : tests check_11269947277d_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十六条（节选）　施工总承包单位、专业承包单位对其所承包工程的建筑业劳务用工活动负总责，应当设立专门的部门或者专职人员进行管理服务；
正向行为及其限定核对
-/
def check_11269947277d_36 : Rule :=
  ⟨"施工总承包单位、专业承包单位对其所承包工程的建筑业劳务用工活动负总责，", .duty, none, "设立", "专门的部门或者专职人员进行管理服务"⟩
theorem rule_11269947277d_36 (e : Evidence) :
    review check_11269947277d_36 e = .fulfilled ∨ review check_11269947277d_36 e = .exercised ∨
      review check_11269947277d_36 e = .prohibited ↔ occurred check_11269947277d_36 e :=
  event_iff check_11269947277d_36 e
example : tests check_11269947277d_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第二十二条（节选）　新建、改建、扩建的建设工程项目，应当使用预拌混凝土和预拌砂浆，
正向行为及其限定核对
-/
def check_733c1a1fa6bb_22 : Rule :=
  ⟨"新建、改建、扩建的建设工程项目，", .duty, none, "使用", "预拌混凝土和预拌砂浆"⟩
theorem rule_733c1a1fa6bb_22 (e : Evidence) :
    review check_733c1a1fa6bb_22 e = .fulfilled ∨ review check_733c1a1fa6bb_22 e = .exercised ∨
      review check_733c1a1fa6bb_22 e = .prohibited ↔ occurred check_733c1a1fa6bb_22 e :=
  event_iff check_733c1a1fa6bb_22 e
example : tests check_733c1a1fa6bb_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第三十六条（节选）　实行集中供热的既有建筑节能改造，应当安装供热系统调控、用热计量和室内温度调控装置；
正向行为及其限定核对
-/
def check_733c1a1fa6bb_36 : Rule :=
  ⟨"实行集中供热的既有建筑节能改造，", .duty, none, "安装", "供热系统调控、用热计量和室内温度调控装置"⟩
theorem rule_733c1a1fa6bb_36 (e : Evidence) :
    review check_733c1a1fa6bb_36 e = .fulfilled ∨ review check_733c1a1fa6bb_36 e = .exercised ∨
      review check_733c1a1fa6bb_36 e = .prohibited ↔ occurred check_733c1a1fa6bb_36 e :=
  event_iff check_733c1a1fa6bb_36 e
example : tests check_733c1a1fa6bb_36 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第十五条（节选）　施工现场作业的建筑起重机械司机、建筑起重机械安装拆卸工、建筑起重信号司索工、高处作业吊篮安装拆卸工、建筑架子工、盾构机械操作工、建筑焊工、建筑电工等人员，应当具有相应的操作资格。
正向行为及其限定核对
-/
def check_a0e88c5e36be_15 : Rule :=
  ⟨"施工现场作业的建筑起重机械司机、建筑起重机械安装拆卸工、建筑起重信号司索工、高处作业吊篮安装拆卸工、建筑架子工、盾构机械操作工、建筑焊工、建筑电工等人员，", .duty, none, "具有", "相应的操作资格"⟩
theorem rule_a0e88c5e36be_15 (e : Evidence) :
    review check_a0e88c5e36be_15 e = .fulfilled ∨ review check_a0e88c5e36be_15 e = .exercised ∨
      review check_a0e88c5e36be_15 e = .prohibited ↔ occurred check_a0e88c5e36be_15 e :=
  event_iff check_a0e88c5e36be_15 e
example : tests check_a0e88c5e36be_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十二条（节选）　市和区人民政府征兵办公室应当采取职能部门派驻等方式适时充实配备工作人员，
正向行为及其限定核对
-/
def check_944667664713_12 : Rule :=
  ⟨"市和区人民政府征兵办公室", .duty, none, "采取", "职能部门派驻等方式适时充实配备工作人员"⟩
theorem rule_944667664713_12 (e : Evidence) :
    review check_944667664713_12 e = .fulfilled ∨ review check_944667664713_12 e = .exercised ∨
      review check_944667664713_12 e = .prohibited ↔ occurred check_944667664713_12 e :=
  event_iff check_944667664713_12 e
example : tests check_944667664713_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十五条（节选）　有关组织和单位制定市民公约、村规民约、学生守则、行业规范，应当体现志愿服务精神。
正向行为及其限定核对
-/
def check_b53dc4842997_35 : Rule :=
  ⟨"有关组织和单位制定市民公约、村规民约、学生守则、行业规范，", .duty, none, "体现", "志愿服务精神"⟩
theorem rule_b53dc4842997_35 (e : Evidence) :
    review check_b53dc4842997_35 e = .fulfilled ∨ review check_b53dc4842997_35 e = .exercised ∨
      review check_b53dc4842997_35 e = .prohibited ↔ occurred check_b53dc4842997_35 e :=
  event_iff check_b53dc4842997_35 e
example : tests check_b53dc4842997_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第七条（节选）　专职督学、兼职督学应当具备国家规定的条件，
正向行为及其限定核对
-/
def check_3335d2aa1361_7 : Rule :=
  ⟨"专职督学、兼职督学", .duty, none, "具备", "国家规定的条件"⟩
theorem rule_3335d2aa1361_7 (e : Evidence) :
    review check_3335d2aa1361_7 e = .fulfilled ∨ review check_3335d2aa1361_7 e = .exercised ∨
      review check_3335d2aa1361_7 e = .prohibited ↔ occurred check_3335d2aa1361_7 e :=
  event_iff check_3335d2aa1361_7 e
example : tests check_3335d2aa1361_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十三条（节选）　在文物保护单位的建设控制地带内进行建设工程，不得破坏文物保护单位的历史风貌，
禁止行为与对象同案核对
-/
def check_1168d93fa383_13 : Rule :=
  ⟨"在文物保护单位的建设控制地带内进行建设工程，", .ban, none, "破坏", "文物保护单位的历史风貌"⟩
theorem rule_1168d93fa383_13 (e : Evidence) :
    review check_1168d93fa383_13 e = .fulfilled ∨ review check_1168d93fa383_13 e = .exercised ∨
      review check_1168d93fa383_13 e = .prohibited ↔ occurred check_1168d93fa383_13 e :=
  event_iff check_1168d93fa383_13 e
example : tests check_1168d93fa383_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第十五条（节选）　区、县人民政府批准前应当征得市文物行政管理部门同意。
正向行为及其限定核对
-/
def check_1168d93fa383_15 : Rule :=
  ⟨"区、县人民政府批准前", .duty, none, "征得", "市文物行政管理部门同意"⟩
theorem rule_1168d93fa383_15 (e : Evidence) :
    review check_1168d93fa383_15 e = .fulfilled ∨ review check_1168d93fa383_15 e = .exercised ∨
      review check_1168d93fa383_15 e = .prohibited ↔ occurred check_1168d93fa383_15 e :=
  event_iff check_1168d93fa383_15 e
example : tests check_1168d93fa383_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十六条（节选）　非国有文物收藏单位终止时，以其名义接受捐赠或者购买的珍贵文物，不得转让给文物收藏单位以外的公民、法人或者其他组织。
禁止行为与对象同案核对
-/
def check_1168d93fa383_26 : Rule :=
  ⟨"非国有文物收藏单位终止时，以其名义接受捐赠或者购买的珍贵文物，", .ban, none, "转让", "给文物收藏单位以外的公民、法人或者其他组织"⟩
theorem rule_1168d93fa383_26 (e : Evidence) :
    review check_1168d93fa383_26 e = .fulfilled ∨ review check_1168d93fa383_26 e = .exercised ∨
      review check_1168d93fa383_26 e = .prohibited ↔ occurred check_1168d93fa383_26 e :=
  event_iff check_1168d93fa383_26 e
example : tests check_1168d93fa383_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第二十九条（节选）　文物市场的举办者或者管理者应当加强对市场内文物经营行为的管理、监督，
正向行为及其限定核对
-/
def check_1168d93fa383_29 : Rule :=
  ⟨"文物市场的举办者或者管理者", .duty, none, "加强", "对市场内文物经营行为的管理、监督"⟩
theorem rule_1168d93fa383_29 (e : Evidence) :
    review check_1168d93fa383_29 e = .fulfilled ∨ review check_1168d93fa383_29 e = .exercised ∨
      review check_1168d93fa383_29 e = .prohibited ↔ occurred check_1168d93fa383_29 e :=
  event_iff check_1168d93fa383_29 e
example : tests check_1168d93fa383_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第三条（节选）　旅游业发展应当贯彻新发展理念，
正向行为及其限定核对
-/
def check_5945dc7423fb_3 : Rule :=
  ⟨"旅游业发展", .duty, none, "贯彻", "新发展理念"⟩
theorem rule_5945dc7423fb_3 (e : Evidence) :
    review check_5945dc7423fb_3 e = .fulfilled ∨ review check_5945dc7423fb_3 e = .exercised ∨
      review check_5945dc7423fb_3 e = .prohibited ↔ occurred check_5945dc7423fb_3 e :=
  event_iff check_5945dc7423fb_3 e
example : tests check_5945dc7423fb_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018290930ba55edf
原文节选
第四十六条（节选）　经营旅行社业务应当依法取得业务经营许可。
正向行为及其限定核对
-/
def check_5945dc7423fb_46 : Rule :=
  ⟨"经营旅行社业务", .duty, (some "依法"), "取得", "业务经营许可"⟩
theorem rule_5945dc7423fb_46 (e : Evidence) :
    review check_5945dc7423fb_46 e = .fulfilled ∨ review check_5945dc7423fb_46 e = .exercised ∨
      review check_5945dc7423fb_46 e = .prohibited ↔ occurred check_5945dc7423fb_46 e :=
  event_iff check_5945dc7423fb_46 e
example : tests check_5945dc7423fb_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第十一条（节选）　任何单位或者个人不得擅自使用无线电频率，
禁止行为明示修饰语核对
-/
def check_a9f4e770646b_11 : Rule :=
  ⟨"任何单位或者个人", .ban, (some "擅自"), "使用", "无线电频率"⟩
theorem rule_a9f4e770646b_11 (e : Evidence) :
    review check_a9f4e770646b_11 e = .fulfilled ∨ review check_a9f4e770646b_11 e = .exercised ∨
      review check_a9f4e770646b_11 e = .prohibited ↔ occurred check_a9f4e770646b_11 e :=
  event_iff check_a9f4e770646b_11 e
example : tests check_a9f4e770646b_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第十一条（节选）　共同生活的其他成年家庭成员应当协助未成年人的父母或者其他监护人教育、保护未成年人。
正向行为及其限定核对
-/
def check_e3984df81cb9_11 : Rule :=
  ⟨"共同生活的其他成年家庭成员", .duty, none, "协助", "未成年人的父母或者其他监护人教育、保护未成年人"⟩
theorem rule_e3984df81cb9_11 (e : Evidence) :
    review check_e3984df81cb9_11 e = .fulfilled ∨ review check_e3984df81cb9_11 e = .exercised ∨
      review check_e3984df81cb9_11 e = .prohibited ↔ occurred check_e3984df81cb9_11 e :=
  event_iff check_e3984df81cb9_11 e
example : tests check_e3984df81cb9_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第五十五条（节选）　学校、图书馆、文化馆、青少年宫、儿童活动中心、儿童之家等公益性场所为未成年人提供的上网设施，应当安装未成年人网络保护软件，
正向行为及其限定核对
-/
def check_e3984df81cb9_55 : Rule :=
  ⟨"学校、图书馆、文化馆、青少年宫、儿童活动中心、儿童之家等公益性场所为未成年人提供的上网设施，", .duty, none, "安装", "未成年人网络保护软件"⟩
theorem rule_e3984df81cb9_55 (e : Evidence) :
    review check_e3984df81cb9_55 e = .fulfilled ∨ review check_e3984df81cb9_55 e = .exercised ∨
      review check_e3984df81cb9_55 e = .prohibited ↔ occurred check_e3984df81cb9_55 e :=
  event_iff check_e3984df81cb9_55 e
example : tests check_e3984df81cb9_55 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第二十七条（节选）　行使监督管理职权的部门及其工作人员不得干涉机动车所有人或者使用人选择排放检验机构和维修单位，
禁止行为与对象同案核对
-/
def check_2f951d25b636_27 : Rule :=
  ⟨"行使监督管理职权的部门及其工作人员", .ban, none, "干涉", "机动车所有人或者使用人选择排放检验机构和维修单位"⟩
theorem rule_2f951d25b636_27 (e : Evidence) :
    review check_2f951d25b636_27 e = .fulfilled ∨ review check_2f951d25b636_27 e = .exercised ∨
      review check_2f951d25b636_27 e = .prohibited ↔ occurred check_2f951d25b636_27 e :=
  event_iff check_2f951d25b636_27 e
example : tests check_2f951d25b636_27 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第十二条（节选）　机关、团体、企业事业单位和其他组织应当确定档案机构或者档案工作人员，
正向行为及其限定核对
-/
def check_a01d2347a516_12 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, none, "确定", "档案机构或者档案工作人员"⟩
theorem rule_a01d2347a516_12 (e : Evidence) :
    review check_a01d2347a516_12 e = .fulfilled ∨ review check_a01d2347a516_12 e = .exercised ∨
      review check_a01d2347a516_12 e = .prohibited ↔ occurred check_a01d2347a516_12 e :=
  event_iff check_a01d2347a516_12 e
example : tests check_a01d2347a516_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十二条（节选）　机关、团体、企业事业单位和其他组织应当加强建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档，
正向行为及其限定核对
-/
def check_a01d2347a516_22 : Rule :=
  ⟨"机关、团体、企业事业单位和其他组织", .duty, none, "加强", "建设项目档案、科学技术研究档案、设备仪器档案、产品档案等科技档案的收集、整理和归档"⟩
theorem rule_a01d2347a516_22 (e : Evidence) :
    review check_a01d2347a516_22 e = .fulfilled ∨ review check_a01d2347a516_22 e = .exercised ∨
      review check_a01d2347a516_22 e = .prohibited ↔ occurred check_a01d2347a516_22 e :=
  event_iff check_a01d2347a516_22 e
example : tests check_a01d2347a516_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第十二条（节选）　各级人民政府及其有关部门对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，应当给予表彰和奖励。
正向行为及其限定核对
-/
def check_f1feda06fcc4_12 : Rule :=
  ⟨"各级人民政府及其有关部门对在社会主义建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，", .duty, none, "给予", "表彰和奖励"⟩
theorem rule_f1feda06fcc4_12 (e : Evidence) :
    review check_f1feda06fcc4_12 e = .fulfilled ∨ review check_f1feda06fcc4_12 e = .exercised ∨
      review check_f1feda06fcc4_12 e = .prohibited ↔ occurred check_f1feda06fcc4_12 e :=
  event_iff check_f1feda06fcc4_12 e
example : tests check_f1feda06fcc4_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十四条（节选）　广播、电视、电影、报刊、网络等媒介应当宣传残疾人事业，
正向行为及其限定核对
-/
def check_f1feda06fcc4_34 : Rule :=
  ⟨"广播、电视、电影、报刊、网络等媒介", .duty, none, "宣传", "残疾人事业"⟩
theorem rule_f1feda06fcc4_34 (e : Evidence) :
    review check_f1feda06fcc4_34 e = .fulfilled ∨ review check_f1feda06fcc4_34 e = .exercised ∨
      review check_f1feda06fcc4_34 e = .prohibited ↔ occurred check_f1feda06fcc4_34 e :=
  event_iff check_f1feda06fcc4_34 e
example : tests check_f1feda06fcc4_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe877416244
原文节选
第五条（节选）　文化、新闻出版、广播电视等部门应当做好殡葬改革、移风易俗的宣传教育工作。
正向行为及其限定核对
-/
def check_64835e543afa_5 : Rule :=
  ⟨"文化、新闻出版、广播电视等部门", .duty, none, "做好", "殡葬改革、移风易俗的宣传教育工作"⟩
theorem rule_64835e543afa_5 (e : Evidence) :
    review check_64835e543afa_5 e = .fulfilled ∨ review check_64835e543afa_5 e = .exercised ∨
      review check_64835e543afa_5 e = .prohibited ↔ occurred check_64835e543afa_5 e :=
  event_iff check_64835e543afa_5 e
example : tests check_64835e543afa_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三十四条（节选）　公民、法人和其他组织应当自觉履行水环境保护义务，
正向行为及其限定核对
-/
def check_6796228f520e_34 : Rule :=
  ⟨"公民、法人和其他组织", .duty, (some "自觉"), "履行", "水环境保护义务"⟩
theorem rule_6796228f520e_34 (e : Evidence) :
    review check_6796228f520e_34 e = .fulfilled ∨ review check_6796228f520e_34 e = .exercised ∨
      review check_6796228f520e_34 e = .prohibited ↔ occurred check_6796228f520e_34 e :=
  event_iff check_6796228f520e_34 e
example : tests check_6796228f520e_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三十八条（节选）　市和有关区生态环境部门应当加强对入河排污口的监督监测和现场检查，
正向行为及其限定核对
-/
def check_1565e1b7abde_38 : Rule :=
  ⟨"市和有关区生态环境部门", .duty, none, "加强", "对入河排污口的监督监测和现场检查"⟩
theorem rule_1565e1b7abde_38 (e : Evidence) :
    review check_1565e1b7abde_38 e = .fulfilled ∨ review check_1565e1b7abde_38 e = .exercised ∨
      review check_1565e1b7abde_38 e = .prohibited ↔ occurred check_1565e1b7abde_38 e :=
  event_iff check_1565e1b7abde_38 e
example : tests check_1565e1b7abde_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十四条（节选）　河道岸线的利用和建设，应当服从河道专业规划和航道整治规划。
正向行为及其限定核对
-/
def check_f3f9cd133403_34 : Rule :=
  ⟨"河道岸线的利用和建设，", .duty, none, "服从", "河道专业规划和航道整治规划"⟩
theorem rule_f3f9cd133403_34 (e : Evidence) :
    review check_f3f9cd133403_34 e = .fulfilled ∨ review check_f3f9cd133403_34 e = .exercised ∨
      review check_f3f9cd133403_34 e = .prohibited ↔ occurred check_f3f9cd133403_34 e :=
  event_iff check_f3f9cd133403_34 e
example : tests check_f3f9cd133403_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第十七条（节选）　具有人事任免权的国家机关对拟任命担任领导职务的国家工作人员，应当进行相关法律知识考试。
正向行为及其限定核对
-/
def check_aac27703cae1_17 : Rule :=
  ⟨"具有人事任免权的国家机关对拟任命担任领导职务的国家工作人员，", .duty, none, "进行", "相关法律知识考试"⟩
theorem rule_aac27703cae1_17 (e : Evidence) :
    review check_aac27703cae1_17 e = .fulfilled ∨ review check_aac27703cae1_17 e = .exercised ∨
      review check_aac27703cae1_17 e = .prohibited ↔ occurred check_aac27703cae1_17 e :=
  event_iff check_aac27703cae1_17 e
example : tests check_aac27703cae1_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第五条（节选）　经营者应当尊重消费者人格，
正向行为及其限定核对
-/
def check_25aa9dd86caf_5 : Rule :=
  ⟨"经营者", .duty, none, "尊重", "消费者人格"⟩
theorem rule_25aa9dd86caf_5 (e : Evidence) :
    review check_25aa9dd86caf_5 e = .fulfilled ∨ review check_25aa9dd86caf_5 e = .exercised ∨
      review check_25aa9dd86caf_5 e = .prohibited ↔ occurred check_25aa9dd86caf_5 e :=
  event_iff check_25aa9dd86caf_5 e
example : tests check_25aa9dd86caf_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第六条（节选）　经营者向消费者提供商品和服务，应当符合保障消费者人身、财产安全的国家、地方或者行业强制性标准，
正向行为及其限定核对
-/
def check_25aa9dd86caf_6 : Rule :=
  ⟨"经营者向消费者提供商品和服务，", .duty, none, "符合", "保障消费者人身、财产安全的国家、地方或者行业强制性标准"⟩
theorem rule_25aa9dd86caf_6 (e : Evidence) :
    review check_25aa9dd86caf_6 e = .fulfilled ∨ review check_25aa9dd86caf_6 e = .exercised ∨
      review check_25aa9dd86caf_6 e = .prohibited ↔ occurred check_25aa9dd86caf_6 e :=
  event_iff check_25aa9dd86caf_6 e
example : tests check_25aa9dd86caf_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十一条（节选）　经营者向未成年人提供商品和服务，应当符合其年龄、智力特点和特殊需要。
正向行为及其限定核对
-/
def check_25aa9dd86caf_11 : Rule :=
  ⟨"经营者向未成年人提供商品和服务，", .duty, none, "符合", "其年龄、智力特点和特殊需要"⟩
theorem rule_25aa9dd86caf_11 (e : Evidence) :
    review check_25aa9dd86caf_11 e = .fulfilled ∨ review check_25aa9dd86caf_11 e = .exercised ∨
      review check_25aa9dd86caf_11 e = .prohibited ↔ occurred check_25aa9dd86caf_11 e :=
  event_iff check_25aa9dd86caf_11 e
example : tests check_25aa9dd86caf_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第十三条（节选）　经营者不得强迫消费者购买商品或者接受服务，
禁止行为与对象同案核对
-/
def check_25aa9dd86caf_13 : Rule :=
  ⟨"经营者", .ban, none, "强迫", "消费者购买商品或者接受服务"⟩
theorem rule_25aa9dd86caf_13 (e : Evidence) :
    review check_25aa9dd86caf_13 e = .fulfilled ∨ review check_25aa9dd86caf_13 e = .exercised ∨
      review check_25aa9dd86caf_13 e = .prohibited ↔ occurred check_25aa9dd86caf_13 e :=
  event_iff check_25aa9dd86caf_13 e
example : tests check_25aa9dd86caf_13 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十七条（节选）　从事洗染、摄影、冲印服务的经营者，应当保证服务质量。
正向行为及其限定核对
-/
def check_25aa9dd86caf_27 : Rule :=
  ⟨"从事洗染、摄影、冲印服务的经营者，", .duty, none, "保证", "服务质量"⟩
theorem rule_25aa9dd86caf_27 (e : Evidence) :
    review check_25aa9dd86caf_27 e = .fulfilled ∨ review check_25aa9dd86caf_27 e = .exercised ∨
      review check_25aa9dd86caf_27 e = .prohibited ↔ occurred check_25aa9dd86caf_27 e :=
  event_iff check_25aa9dd86caf_27 e
example : tests check_25aa9dd86caf_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第十二条（节选）　各部门、各单位应当进行吸烟危害健康的宣传教育，
正向行为及其限定核对
-/
def check_cdf1fbc5e57d_12 : Rule :=
  ⟨"各部门、各单位", .duty, none, "进行", "吸烟危害健康的宣传教育"⟩
theorem rule_cdf1fbc5e57d_12 (e : Evidence) :
    review check_cdf1fbc5e57d_12 e = .fulfilled ∨ review check_cdf1fbc5e57d_12 e = .exercised ∨
      review check_cdf1fbc5e57d_12 e = .prohibited ↔ occurred check_cdf1fbc5e57d_12 e :=
  event_iff check_cdf1fbc5e57d_12 e
example : tests check_cdf1fbc5e57d_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第二十八条（节选）　市民应当积极参加本单位或者社区组织的爱国卫生活动，
正向行为及其限定核对
-/
def check_cdf1fbc5e57d_28 : Rule :=
  ⟨"市民", .duty, (some "积极"), "参加", "本单位或者社区组织的爱国卫生活动"⟩
theorem rule_cdf1fbc5e57d_28 (e : Evidence) :
    review check_cdf1fbc5e57d_28 e = .fulfilled ∨ review check_cdf1fbc5e57d_28 e = .exercised ∨
      review check_cdf1fbc5e57d_28 e = .prohibited ↔ occurred check_cdf1fbc5e57d_28 e :=
  event_iff check_cdf1fbc5e57d_28 e
example : tests check_cdf1fbc5e57d_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十一条（节选）　利用物业共用部位、共用设施设备从事经营活动的，不得影响房屋安全和正常使用，
禁止行为与对象同案核对
-/
def check_d020bc3e5b24_51 : Rule :=
  ⟨"利用物业共用部位、共用设施设备从事经营活动的，", .ban, none, "影响", "房屋安全和正常使用"⟩
theorem rule_d020bc3e5b24_51 (e : Evidence) :
    review check_d020bc3e5b24_51 e = .fulfilled ∨ review check_d020bc3e5b24_51 e = .exercised ∨
      review check_d020bc3e5b24_51 e = .prohibited ↔ occurred check_d020bc3e5b24_51 e :=
  event_iff check_d020bc3e5b24_51 e
example : tests check_d020bc3e5b24_51 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第六十二条（节选）　物业管理服务费可以采取包干制或者酬金制等形式。
可选行为及其限定核对
-/
def check_d020bc3e5b24_62 : Rule :=
  ⟨"物业管理服务费", .option, none, "采取", "包干制或者酬金制等形式"⟩
theorem rule_d020bc3e5b24_62 (e : Evidence) :
    review check_d020bc3e5b24_62 e = .fulfilled ∨ review check_d020bc3e5b24_62 e = .exercised ∨
      review check_d020bc3e5b24_62 e = .prohibited ↔ occurred check_d020bc3e5b24_62 e :=
  event_iff check_d020bc3e5b24_62 e
example : tests check_d020bc3e5b24_62 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三十七条（节选）　电梯使用单位应当保证其管理的电梯安全运行，
正向行为及其限定核对
-/
def check_d171608ee244_37 : Rule :=
  ⟨"电梯使用单位", .duty, none, "保证", "其管理的电梯安全运行"⟩
theorem rule_d171608ee244_37 (e : Evidence) :
    review check_d171608ee244_37 e = .fulfilled ∨ review check_d171608ee244_37 e = .exercised ∨
      review check_d171608ee244_37 e = .prohibited ↔ occurred check_d171608ee244_37 e :=
  event_iff check_d171608ee244_37 e
example : tests check_d171608ee244_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十一条（节选）　加强自然保护区等各类自然保护地的管理和保护，禁止破坏自然保护区等各类自然保护地的生态环境。
禁止行为与对象同案核对
-/
def check_bff3b40f8659_31 : Rule :=
  ⟨"加强自然保护区等各类自然保护地的管理和保护，", .ban, none, "破坏", "自然保护区等各类自然保护地的生态环境"⟩
theorem rule_bff3b40f8659_31 (e : Evidence) :
    review check_bff3b40f8659_31 e = .fulfilled ∨ review check_bff3b40f8659_31 e = .exercised ∨
      review check_bff3b40f8659_31 e = .prohibited ↔ occurred check_bff3b40f8659_31 e :=
  event_iff check_bff3b40f8659_31 e
example : tests check_bff3b40f8659_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第三十九条（节选）　宾馆、商场、餐饮、洗浴等服务性企业应当采用有利于保护生态环境和资源循环利用的产品，
正向行为及其限定核对
-/
def check_bff3b40f8659_39 : Rule :=
  ⟨"宾馆、商场、餐饮、洗浴等服务性企业", .duty, none, "采用", "有利于保护生态环境和资源循环利用的产品"⟩
theorem rule_bff3b40f8659_39 (e : Evidence) :
    review check_bff3b40f8659_39 e = .fulfilled ∨ review check_bff3b40f8659_39 e = .exercised ∨
      review check_bff3b40f8659_39 e = .prohibited ↔ occurred check_bff3b40f8659_39 e :=
  event_iff check_bff3b40f8659_39 e
example : tests check_bff3b40f8659_39 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第七条（节选）　各级机关、人民团体、企业事业单位、基层群众性自治组织、行业协会和其他社会组织应当做好本单位、本系统、本行业的矛盾纠纷源头预防、排查预警、调处化解工作。
正向行为及其限定核对
-/
def check_2aa8d306f41a_7 : Rule :=
  ⟨"各级机关、人民团体、企业事业单位、基层群众性自治组织、行业协会和其他社会组织", .duty, none, "做好", "本单位、本系统、本行业的矛盾纠纷源头预防、排查预警、调处化解工作"⟩
theorem rule_2aa8d306f41a_7 (e : Evidence) :
    review check_2aa8d306f41a_7 e = .fulfilled ∨ review check_2aa8d306f41a_7 e = .exercised ∨
      review check_2aa8d306f41a_7 e = .prohibited ↔ occurred check_2aa8d306f41a_7 e :=
  event_iff check_2aa8d306f41a_7 e
example : tests check_2aa8d306f41a_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005a147689b
原文节选
第四条（节选）　勘查、开采矿产资源，应当保护地质环境和自然景观，
正向行为及其限定核对
-/
def check_f9fb3963a707_4 : Rule :=
  ⟨"勘查、开采矿产资源，", .duty, none, "保护", "地质环境和自然景观"⟩
theorem rule_f9fb3963a707_4 (e : Evidence) :
    review check_f9fb3963a707_4 e = .fulfilled ∨ review check_f9fb3963a707_4 e = .exercised ∨
      review check_f9fb3963a707_4 e = .prohibited ↔ occurred check_f9fb3963a707_4 e :=
  event_iff check_f9fb3963a707_4 e
example : tests check_f9fb3963a707_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十八条（节选）　餐饮、娱乐、住宿等服务性企业，应当采用节能、节水、节材和有利于保护生态环境的产品，
正向行为及其限定核对
-/
def check_c4127df071bb_38 : Rule :=
  ⟨"餐饮、娱乐、住宿等服务性企业，", .duty, none, "采用", "节能、节水、节材和有利于保护生态环境的产品"⟩
theorem rule_c4127df071bb_38 (e : Evidence) :
    review check_c4127df071bb_38 e = .fulfilled ∨ review check_c4127df071bb_38 e = .exercised ∨
      review check_c4127df071bb_38 e = .prohibited ↔ occurred check_c4127df071bb_38 e :=
  event_iff check_c4127df071bb_38 e
example : tests check_c4127df071bb_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第四条（节选）　禁毒是全社会的共同责任，本市国家机关、社会团体、企业事业单位以及其他组织和公民，应当依法履行禁毒职责或者义务。
正向行为及其限定核对
-/
def check_059695ed251c_4 : Rule :=
  ⟨"禁毒是全社会的共同责任，本市国家机关、社会团体、企业事业单位以及其他组织和公民，", .duty, (some "依法"), "履行", "禁毒职责或者义务"⟩
theorem rule_059695ed251c_4 (e : Evidence) :
    review check_059695ed251c_4 e = .fulfilled ∨ review check_059695ed251c_4 e = .exercised ∨
      review check_059695ed251c_4 e = .prohibited ↔ occurred check_059695ed251c_4 e :=
  event_iff check_059695ed251c_4 e
example : tests check_059695ed251c_4 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《天津市禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282da5a270ef
原文节选
第二十八条（节选）　招聘国家工作人员和征招公民入伍，应当进行吸毒人员信息核查比对，
正向行为及其限定核对
-/
def check_059695ed251c_28 : Rule :=
  ⟨"招聘国家工作人员和征招公民入伍，", .duty, none, "进行", "吸毒人员信息核查比对"⟩
theorem rule_059695ed251c_28 (e : Evidence) :
    review check_059695ed251c_28 e = .fulfilled ∨ review check_059695ed251c_28 e = .exercised ∨
      review check_059695ed251c_28 e = .prohibited ↔ occurred check_059695ed251c_28 e :=
  event_iff check_059695ed251c_28 e
example : tests check_059695ed251c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第二条（节选）　本市科学技术进步工作应当贯彻落实自主创新、引领发展、人才为本、开放融合的指导方针，
正向行为及其限定核对
-/
def check_31d3ab42cd18_2 : Rule :=
  ⟨"本市科学技术进步工作", .duty, none, "贯彻", "落实自主创新、引领发展、人才为本、开放融合的指导方针"⟩
theorem rule_31d3ab42cd18_2 (e : Evidence) :
    review check_31d3ab42cd18_2 e = .fulfilled ∨ review check_31d3ab42cd18_2 e = .exercised ∨
      review check_31d3ab42cd18_2 e = .prohibited ↔ occurred check_31d3ab42cd18_2 e :=
  event_iff check_31d3ab42cd18_2 e
example : tests check_31d3ab42cd18_2 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第九条（节选）　全社会都应当尊重劳动、尊重知识、尊重人才、尊重创造，
正向行为及其限定核对
-/
def check_31d3ab42cd18_9 : Rule :=
  ⟨"全社会都", .duty, none, "尊重", "劳动、尊重知识、尊重人才、尊重创造"⟩
theorem rule_31d3ab42cd18_9 (e : Evidence) :
    review check_31d3ab42cd18_9 e = .fulfilled ∨ review check_31d3ab42cd18_9 e = .exercised ∨
      review check_31d3ab42cd18_9 e = .prohibited ↔ occurred check_31d3ab42cd18_9 e :=
  event_iff check_31d3ab42cd18_9 e
example : tests check_31d3ab42cd18_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第十八条（节选）　市和区人民政府以及有关部门，红色资源中的旧址、遗址或者场所以及英雄烈士纪念设施和其他纪念设施的保护责任人，应当加强专业人才队伍建设，
正向行为及其限定核对
-/
def check_73ae437a02ae_18 : Rule :=
  ⟨"市和区人民政府以及有关部门，红色资源中的旧址、遗址或者场所以及英雄烈士纪念设施和其他纪念设施的保护责任人，", .duty, none, "加强", "专业人才队伍建设"⟩
theorem rule_73ae437a02ae_18 (e : Evidence) :
    review check_73ae437a02ae_18 e = .fulfilled ∨ review check_73ae437a02ae_18 e = .exercised ∨
      review check_73ae437a02ae_18 e = .prohibited ↔ occurred check_73ae437a02ae_18 e :=
  event_iff check_73ae437a02ae_18 e
example : tests check_73ae437a02ae_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第十条（节选）　进口商品应当使用国家法定计量单位。
正向行为及其限定核对
-/
def check_7a93d9ae69e7_10 : Rule :=
  ⟨"进口商品", .duty, none, "使用", "国家法定计量单位"⟩
theorem rule_7a93d9ae69e7_10 (e : Evidence) :
    review check_7a93d9ae69e7_10 e = .fulfilled ∨ review check_7a93d9ae69e7_10 e = .exercised ∨
      review check_7a93d9ae69e7_10 e = .prohibited ↔ occurred check_7a93d9ae69e7_10 e :=
  event_iff check_7a93d9ae69e7_10 e
example : tests check_7a93d9ae69e7_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十四条（节选）　企业、事业单位应当进行计量器具的校准，
正向行为及其限定核对
-/
def check_7a93d9ae69e7_24 : Rule :=
  ⟨"企业、事业单位", .duty, none, "进行", "计量器具的校准"⟩
theorem rule_7a93d9ae69e7_24 (e : Evidence) :
    review check_7a93d9ae69e7_24 e = .fulfilled ∨ review check_7a93d9ae69e7_24 e = .exercised ∨
      review check_7a93d9ae69e7_24 e = .prohibited ↔ occurred check_7a93d9ae69e7_24 e :=
  event_iff check_7a93d9ae69e7_24 e
example : tests check_7a93d9ae69e7_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十八条（节选）　交通运输主管部门应当做好客运市场信息采集工作，
正向行为及其限定核对
-/
def check_b31ded5f9ff3_18 : Rule :=
  ⟨"交通运输主管部门", .duty, none, "做好", "客运市场信息采集工作"⟩
theorem rule_b31ded5f9ff3_18 (e : Evidence) :
    review check_b31ded5f9ff3_18 e = .fulfilled ∨ review check_b31ded5f9ff3_18 e = .exercised ∨
      review check_b31ded5f9ff3_18 e = .prohibited ↔ occurred check_b31ded5f9ff3_18 e :=
  event_iff check_b31ded5f9ff3_18 e
example : tests check_b31ded5f9ff3_18 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第三十五条（节选）　商品交易市场开办者应当加强市场巡查，
正向行为及其限定核对
-/
def check_898ca07b41fa_35 : Rule :=
  ⟨"商品交易市场开办者", .duty, none, "加强", "市场巡查"⟩
theorem rule_898ca07b41fa_35 (e : Evidence) :
    review check_898ca07b41fa_35 e = .fulfilled ∨ review check_898ca07b41fa_35 e = .exercised ∨
      review check_898ca07b41fa_35 e = .prohibited ↔ occurred check_898ca07b41fa_35 e :=
  event_iff check_898ca07b41fa_35 e
example : tests check_898ca07b41fa_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十九条（节选）　在汛期或者其他发生紧急汛情、潮情、旱情时期，河道、水库、闸坝、海堤、泵站、码头、排水工程设施等的使用，必须服从市或者区防汛抗旱指挥机构的统一调度和指挥；
正向行为及其限定核对
-/
def check_9a1738c56eb8_29 : Rule :=
  ⟨"在汛期或者其他发生紧急汛情、潮情、旱情时期，河道、水库、闸坝、海堤、泵站、码头、排水工程设施等的使用，", .duty, none, "服从", "市或者区防汛抗旱指挥机构的统一调度和指挥"⟩
theorem rule_9a1738c56eb8_29 (e : Evidence) :
    review check_9a1738c56eb8_29 e = .fulfilled ∨ review check_9a1738c56eb8_29 e = .exercised ∨
      review check_9a1738c56eb8_29 e = .prohibited ↔ occurred check_9a1738c56eb8_29 e :=
  event_iff check_9a1738c56eb8_29 e
example : tests check_9a1738c56eb8_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十三条（节选）　食品安全监督管理部门在食品安全监督管理工作中，可以采用国家规定的食品快速检测方法开展抽查检测。
可选行为及其限定核对
-/
def check_19272fb95564_73 : Rule :=
  ⟨"食品安全监督管理部门在食品安全监督管理工作中，", .option, none, "采用", "国家规定的食品快速检测方法开展抽查检测"⟩
theorem rule_19272fb95564_73 (e : Evidence) :
    review check_19272fb95564_73 e = .fulfilled ∨ review check_19272fb95564_73 e = .exercised ∨
      review check_19272fb95564_73 e = .prohibited ↔ occurred check_19272fb95564_73 e :=
  event_iff check_19272fb95564_73 e
example : tests check_19272fb95564_73 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
