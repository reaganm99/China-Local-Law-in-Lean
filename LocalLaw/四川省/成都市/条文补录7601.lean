import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《成都市《中华人民共和国河道管理条例》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
原文节选
第十九条（节选）　传承和弘扬治水兴水相关的非物质文化遗产等活动，应当服从防汛抗旱要求。
正向行为及其限定核对
-/
def check_69225fb6b000_19 : Rule :=
  ⟨"传承和弘扬治水兴水相关的非物质文化遗产等活动，", .duty, none, "服从", "防汛抗旱要求"⟩
theorem rule_69225fb6b000_19 (e : Evidence) :
    review check_69225fb6b000_19 e = .fulfilled ∨ review check_69225fb6b000_19 e = .exercised ∨
      review check_69225fb6b000_19 e = .prohibited ↔ occurred check_69225fb6b000_19 e :=
  event_iff check_69225fb6b000_19 e
example : tests check_69225fb6b000_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第三十三条（节选）　当事人对渔业行政主管部门或者渔政监督管理机构的具体行政行为不服的，可以依法申请行政复议或者提起行政诉讼，
可选行为及其限定核对
-/
def check_10943c2a2fd2_33 : Rule :=
  ⟨"当事人对渔业行政主管部门或者渔政监督管理机构的具体行政行为不服的，", .option, (some "依法"), "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_10943c2a2fd2_33 (e : Evidence) :
    review check_10943c2a2fd2_33 e = .fulfilled ∨ review check_10943c2a2fd2_33 e = .exercised ∨
      review check_10943c2a2fd2_33 e = .prohibited ↔ occurred check_10943c2a2fd2_33 e :=
  event_iff check_10943c2a2fd2_33 e
example : tests check_10943c2a2fd2_33 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

/- 《成都市三岔湖水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a042142b770a84
原文节选
第二十七条（节选）　外围控制区内应当建设城乡污水集中处理设施及配套管网，
正向行为及其限定核对
-/
def check_fd93cda3a578_27 : Rule :=
  ⟨"外围控制区内", .duty, none, "建设", "城乡污水集中处理设施及配套管网"⟩
theorem rule_fd93cda3a578_27 (e : Evidence) :
    review check_fd93cda3a578_27 e = .fulfilled ∨ review check_fd93cda3a578_27 e = .exercised ∨
      review check_fd93cda3a578_27 e = .prohibited ↔ occurred check_fd93cda3a578_27 e :=
  event_iff check_fd93cda3a578_27 e
example : tests check_fd93cda3a578_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第二十九条（节选）　供水、供电等单位应当保障公厕的水、电供应，
正向行为及其限定核对
-/
def check_a88d2e34a41d_29 : Rule :=
  ⟨"供水、供电等单位", .duty, none, "保障", "公厕的水、电供应"⟩
theorem rule_a88d2e34a41d_29 (e : Evidence) :
    review check_a88d2e34a41d_29 e = .fulfilled ∨ review check_a88d2e34a41d_29 e = .exercised ∨
      review check_a88d2e34a41d_29 e = .prohibited ↔ occurred check_a88d2e34a41d_29 e :=
  event_iff check_a88d2e34a41d_29 e
example : tests check_a88d2e34a41d_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ce3835639a5
原文节选
第十五条（节选）　任何组织或者个人不得擅自改变养老服务设施建设用地的用途，
禁止行为明示修饰语核对
-/
def check_f429f881d0e9_15 : Rule :=
  ⟨"任何组织或者个人", .ban, (some "擅自"), "改变", "养老服务设施建设用地的用途"⟩
theorem rule_f429f881d0e9_15 (e : Evidence) :
    review check_f429f881d0e9_15 e = .fulfilled ∨ review check_f429f881d0e9_15 e = .exercised ∨
      review check_f429f881d0e9_15 e = .prohibited ↔ occurred check_f429f881d0e9_15 e :=
  event_iff check_f429f881d0e9_15 e
example : tests check_f429f881d0e9_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《成都市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01c92c035362
原文节选
第二十六条（节选）　因公共利益确需利用园林绿地地下空间的，不得破坏原有地形地貌、水体等园林绿化景观，
禁止行为与对象同案核对
-/
def check_09c8087cfe6e_26 : Rule :=
  ⟨"因公共利益确需利用园林绿地地下空间的，", .ban, none, "破坏", "原有地形地貌、水体等园林绿化景观"⟩
theorem rule_09c8087cfe6e_26 (e : Evidence) :
    review check_09c8087cfe6e_26 e = .fulfilled ∨ review check_09c8087cfe6e_26 e = .exercised ∨
      review check_09c8087cfe6e_26 e = .prohibited ↔ occurred check_09c8087cfe6e_26 e :=
  event_iff check_09c8087cfe6e_26 e
example : tests check_09c8087cfe6e_26 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《成都市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181c85e50a83e34
原文节选
第三十五条（节选）　具备城市市政基础设施功能，符合国家相关技术标准的地下空间建设项目，应当纳入城市市政基础设施，
正向行为及其限定核对
-/
def check_0b453f2f8185_35 : Rule :=
  ⟨"具备城市市政基础设施功能，符合国家相关技术标准的地下空间建设项目，", .duty, none, "纳入", "城市市政基础设施"⟩
theorem rule_0b453f2f8185_35 (e : Evidence) :
    review check_0b453f2f8185_35 e = .fulfilled ∨ review check_0b453f2f8185_35 e = .exercised ∨
      review check_0b453f2f8185_35 e = .prohibited ↔ occurred check_0b453f2f8185_35 e :=
  event_iff check_0b453f2f8185_35 e
example : tests check_0b453f2f8185_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第六条（节选）　市和区（市）县地名管理和地名标志设置所需经费应当纳入同级财政预算。
正向行为及其限定核对
-/
def check_9d4a7a2729ee_6 : Rule :=
  ⟨"市和区（市）县地名管理和地名标志设置所需经费", .duty, none, "纳入", "同级财政预算"⟩
theorem rule_9d4a7a2729ee_6 (e : Evidence) :
    review check_9d4a7a2729ee_6 e = .fulfilled ∨ review check_9d4a7a2729ee_6 e = .exercised ∨
      review check_9d4a7a2729ee_6 e = .prohibited ↔ occurred check_9d4a7a2729ee_6 e :=
  event_iff check_9d4a7a2729ee_6 e
example : tests check_9d4a7a2729ee_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173513cb7911e4c
原文节选
第八条（节选）　地名命名应当符合地名总体规划的要求，
正向行为及其限定核对
-/
def check_9d4a7a2729ee_8 : Rule :=
  ⟨"地名命名", .duty, none, "符合", "地名总体规划的要求"⟩
theorem rule_9d4a7a2729ee_8 (e : Evidence) :
    review check_9d4a7a2729ee_8 e = .fulfilled ∨ review check_9d4a7a2729ee_8 e = .exercised ∨
      review check_9d4a7a2729ee_8 e = .prohibited ↔ occurred check_9d4a7a2729ee_8 e :=
  event_iff check_9d4a7a2729ee_8 e
example : tests check_9d4a7a2729ee_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第七条（节选）　地方立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_13842227fe27_7 : Rule :=
  ⟨"地方立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_13842227fe27_7 (e : Evidence) :
    review check_13842227fe27_7 e = .fulfilled ∨ review check_13842227fe27_7 e = .exercised ∨
      review check_13842227fe27_7 e = .prohibited ↔ occurred check_13842227fe27_7 e :=
  event_iff check_13842227fe27_7 e
example : tests check_13842227fe27_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第九条（节选）　地方立法应当适应改革发展需要，
正向行为及其限定核对
-/
def check_13842227fe27_9 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革发展需要"⟩
theorem rule_13842227fe27_9 (e : Evidence) :
    review check_13842227fe27_9 e = .fulfilled ∨ review check_13842227fe27_9 e = .exercised ∨
      review check_13842227fe27_9 e = .prohibited ↔ occurred check_13842227fe27_9 e :=
  event_iff check_13842227fe27_9 e
example : tests check_13842227fe27_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f290f35d62953
原文节选
第二十四条（节选）　法规案与本市现行有效法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_13842227fe27_24 : Rule :=
  ⟨"法规案与本市现行有效法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_13842227fe27_24 (e : Evidence) :
    review check_13842227fe27_24 e = .fulfilled ∨ review check_13842227fe27_24 e = .exercised ∨
      review check_13842227fe27_24 e = .prohibited ↔ occurred check_13842227fe27_24 e :=
  event_iff check_13842227fe27_24 e
example : tests check_13842227fe27_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddabbe7761ef1
原文节选
第七条（节选）　本市大力推广绿色公交，城市公共汽车客运运营企业新增或者更换公共汽车应当采用新能源车，
正向行为及其限定核对
-/
def check_dcffcea8d02f_7 : Rule :=
  ⟨"本市大力推广绿色公交，城市公共汽车客运运营企业新增或者更换公共汽车", .duty, none, "采用", "新能源车"⟩
theorem rule_dcffcea8d02f_7 (e : Evidence) :
    review check_dcffcea8d02f_7 e = .fulfilled ∨ review check_dcffcea8d02f_7 e = .exercised ∨
      review check_dcffcea8d02f_7 e = .prohibited ↔ occurred check_dcffcea8d02f_7 e :=
  event_iff check_dcffcea8d02f_7 e
example : tests check_dcffcea8d02f_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十条（节选）　新建建筑风貌应当充分体现天府文化、地域特色和时代风尚，
正向行为及其限定核对
-/
def check_9bd4cf5abcf3_40 : Rule :=
  ⟨"新建建筑风貌", .duty, (some "充分"), "体现", "天府文化、地域特色和时代风尚"⟩
theorem rule_9bd4cf5abcf3_40 (e : Evidence) :
    review check_9bd4cf5abcf3_40 e = .fulfilled ∨ review check_9bd4cf5abcf3_40 e = .exercised ∨
      review check_9bd4cf5abcf3_40 e = .prohibited ↔ occurred check_9bd4cf5abcf3_40 e :=
  event_iff check_9bd4cf5abcf3_40 e
example : tests check_9bd4cf5abcf3_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十一条（节选）　建筑外立面应当使用清洁、环保、耐久并与建筑周边环境相协调的材料。
正向行为及其限定核对
-/
def check_9bd4cf5abcf3_41 : Rule :=
  ⟨"建筑外立面", .duty, none, "使用", "清洁、环保、耐久并与建筑周边环境相协调的材料"⟩
theorem rule_9bd4cf5abcf3_41 (e : Evidence) :
    review check_9bd4cf5abcf3_41 e = .fulfilled ∨ review check_9bd4cf5abcf3_41 e = .exercised ∨
      review check_9bd4cf5abcf3_41 e = .prohibited ↔ occurred check_9bd4cf5abcf3_41 e :=
  event_iff check_9bd4cf5abcf3_41 e
example : tests check_9bd4cf5abcf3_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第四十三条（节选）　临街建筑外墙应当保持整洁、完好，
正向行为及其限定核对
-/
def check_9bd4cf5abcf3_43 : Rule :=
  ⟨"临街建筑外墙", .duty, none, "保持", "整洁、完好"⟩
theorem rule_9bd4cf5abcf3_43 (e : Evidence) :
    review check_9bd4cf5abcf3_43 e = .fulfilled ∨ review check_9bd4cf5abcf3_43 e = .exercised ∨
      review check_9bd4cf5abcf3_43 e = .prohibited ↔ occurred check_9bd4cf5abcf3_43 e :=
  event_iff check_9bd4cf5abcf3_43 e
example : tests check_9bd4cf5abcf3_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db93463434d14
原文节选
第二十条（节选）　城市更新范围内已取得土地和规划审批手续的建（构）筑物，可以纳入项目实施方案并依法办理相关手续。
可选行为及其限定核对
-/
def check_8b551e7085db_20 : Rule :=
  ⟨"城市更新范围内已取得土地和规划审批手续的建（构）筑物，", .option, none, "纳入", "项目实施方案并依法办理相关手续"⟩
theorem rule_8b551e7085db_20 (e : Evidence) :
    review check_8b551e7085db_20 e = .fulfilled ∨ review check_8b551e7085db_20 e = .exercised ∨
      review check_8b551e7085db_20 e = .prohibited ↔ occurred check_8b551e7085db_20 e :=
  event_iff check_8b551e7085db_20 e
example : tests check_8b551e7085db_20 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《成都市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca3f8f1456a9c
原文节选
第三十二条（节选）　电力、通信、供水、燃料供应等相关单位，应当保证城市轨道交通用电、通信、用水、燃料等需求。
正向行为及其限定核对
-/
def check_41d7b33bcc53_32 : Rule :=
  ⟨"电力、通信、供水、燃料供应等相关单位，", .duty, none, "保证", "城市轨道交通用电、通信、用水、燃料等需求"⟩
theorem rule_41d7b33bcc53_32 (e : Evidence) :
    review check_41d7b33bcc53_32 e = .fulfilled ∨ review check_41d7b33bcc53_32 e = .exercised ∨
      review check_41d7b33bcc53_32 e = .prohibited ↔ occurred check_41d7b33bcc53_32 e :=
  event_iff check_41d7b33bcc53_32 e
example : tests check_41d7b33bcc53_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1570e56264333
原文节选
第三十八条（节选）　民用建筑的内墙外墙涂料应当使用水性涂料，
正向行为及其限定核对
-/
def check_e5d34c41c2db_38 : Rule :=
  ⟨"民用建筑的内墙外墙涂料", .duty, none, "使用", "水性涂料"⟩
theorem rule_e5d34c41c2db_38 (e : Evidence) :
    review check_e5d34c41c2db_38 e = .fulfilled ∨ review check_e5d34c41c2db_38 e = .exercised ∨
      review check_e5d34c41c2db_38 e = .prohibited ↔ occurred check_e5d34c41c2db_38 e :=
  event_iff check_e5d34c41c2db_38 e
example : tests check_e5d34c41c2db_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市宗教活动场所管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287350e83149
原文节选
第十七条（节选）　改建、扩建宗教活动场所或者在场所内改建、新建建（构）筑物的，应当符合城乡规划，
正向行为及其限定核对
-/
def check_6703b884312d_17 : Rule :=
  ⟨"改建、扩建宗教活动场所或者在场所内改建、新建建（构）筑物的，", .duty, none, "符合", "城乡规划"⟩
theorem rule_6703b884312d_17 (e : Evidence) :
    review check_6703b884312d_17 e = .fulfilled ∨ review check_6703b884312d_17 e = .exercised ∨
      review check_6703b884312d_17 e = .prohibited ↔ occurred check_6703b884312d_17 e :=
  event_iff check_6703b884312d_17 e
example : tests check_6703b884312d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第十二条（节选）　大众传播媒介应当承担社会责任，
正向行为及其限定核对
-/
def check_b038cac912cf_12 : Rule :=
  ⟨"大众传播媒介", .duty, none, "承担", "社会责任"⟩
theorem rule_b038cac912cf_12 (e : Evidence) :
    review check_b038cac912cf_12 e = .fulfilled ∨ review check_b038cac912cf_12 e = .exercised ∨
      review check_b038cac912cf_12 e = .prohibited ↔ occurred check_b038cac912cf_12 e :=
  event_iff check_b038cac912cf_12 e
example : tests check_b038cac912cf_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市就业促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c18264bc
原文节选
第四十六条（节选）　市和区(市)县人民政府应当发挥失业保险基金促进就业和稳定就业的作用。
正向行为及其限定核对
-/
def check_b038cac912cf_46 : Rule :=
  ⟨"市和区(市)县人民政府", .duty, none, "发挥", "失业保险基金促进就业和稳定就业的作用"⟩
theorem rule_b038cac912cf_46 (e : Evidence) :
    review check_b038cac912cf_46 e = .fulfilled ∨ review check_b038cac912cf_46 e = .exercised ∨
      review check_b038cac912cf_46 e = .prohibited ↔ occurred check_b038cac912cf_46 e :=
  event_iff check_b038cac912cf_46 e
example : tests check_b038cac912cf_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第五十五条（节选）　区（市）县城市管理部门经上级城市管理部门批准，可以委托街道办事处、镇（乡）人民政府实施行政处罚。
可选行为及其限定核对
-/
def check_20990d653258_55 : Rule :=
  ⟨"区（市）县城市管理部门经上级城市管理部门批准，", .option, none, "委托", "街道办事处、镇（乡）人民政府实施行政处罚"⟩
theorem rule_20990d653258_55 (e : Evidence) :
    review check_20990d653258_55 e = .fulfilled ∨ review check_20990d653258_55 e = .exercised ∨
      review check_20990d653258_55 e = .prohibited ↔ occurred check_20990d653258_55 e :=
  event_iff check_20990d653258_55 e
example : tests check_20990d653258_55 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《成都市未成年人安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128238db065a9
原文节选
第二十七条（节选）　学校生产经营学生食品，必须依法取得卫生许可证等有关证照，
正向行为及其限定核对
-/
def check_999769ae7558_27 : Rule :=
  ⟨"学校生产经营学生食品，", .duty, (some "依法"), "取得", "卫生许可证等有关证照"⟩
theorem rule_999769ae7558_27 (e : Evidence) :
    review check_999769ae7558_27 e = .fulfilled ∨ review check_999769ae7558_27 e = .exercised ∨
      review check_999769ae7558_27 e = .prohibited ↔ occurred check_999769ae7558_27 e :=
  event_iff check_999769ae7558_27 e
example : tests check_999769ae7558_27 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《成都市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042142a1d5c56
原文节选
第十四条（节选）　新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，应当依法进行环境影响评价，
正向行为及其限定核对
-/
def check_709a0cf85ff7_14 : Rule :=
  ⟨"新建、改建、扩建直接或者间接向水体排放污染物的建设项目和其他水上设施，", .duty, (some "依法"), "进行", "环境影响评价"⟩
theorem rule_709a0cf85ff7_14 (e : Evidence) :
    review check_709a0cf85ff7_14 e = .fulfilled ∨ review check_709a0cf85ff7_14 e = .exercised ∨
      review check_709a0cf85ff7_14 e = .prohibited ↔ occurred check_709a0cf85ff7_14 e :=
  event_iff check_709a0cf85ff7_14 e
example : tests check_709a0cf85ff7_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《成都市烟草专卖管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612881a7ed3ad9
原文节选
第七条（节选）　生产烟草专卖品，应当依法取得国务院烟草专卖行政主管部门批准的烟草专卖生产企业许可证。
正向行为及其限定核对
-/
def check_ccabcc784b16_7 : Rule :=
  ⟨"生产烟草专卖品，", .duty, (some "依法"), "取得", "国务院烟草专卖行政主管部门批准的烟草专卖生产企业许可证"⟩
theorem rule_ccabcc784b16_7 (e : Evidence) :
    review check_ccabcc784b16_7 e = .fulfilled ∨ review check_ccabcc784b16_7 e = .exercised ∨
      review check_ccabcc784b16_7 e = .prohibited ↔ occurred check_ccabcc784b16_7 e :=
  event_iff check_ccabcc784b16_7 e
example : tests check_ccabcc784b16_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《成都市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f290bb414323d
原文节选
第三十六条（节选）　候补委员可以列席业主委员会会议，
可选行为及其限定核对
-/
def check_82d30cd49249_36 : Rule :=
  ⟨"候补委员", .option, none, "列席", "业主委员会会议"⟩
theorem rule_82d30cd49249_36 (e : Evidence) :
    review check_82d30cd49249_36 e = .fulfilled ∨ review check_82d30cd49249_36 e = .exercised ∨
      review check_82d30cd49249_36 e = .prohibited ↔ occurred check_82d30cd49249_36 e :=
  event_iff check_82d30cd49249_36 e
example : tests check_82d30cd49249_36 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第十条（节选）　环城生态区总体规划应当确定环城生态区生态用地和建设用地控制区的规模、用途、形态要求等事项。
正向行为及其限定核对
-/
def check_ab30fc61aa5b_10 : Rule :=
  ⟨"环城生态区总体规划", .duty, none, "确定", "环城生态区生态用地和建设用地控制区的规模、用途、形态要求等事项"⟩
theorem rule_ab30fc61aa5b_10 (e : Evidence) :
    review check_ab30fc61aa5b_10 e = .fulfilled ∨ review check_ab30fc61aa5b_10 e = .exercised ∨
      review check_ab30fc61aa5b_10 e = .prohibited ↔ occurred check_ab30fc61aa5b_10 e :=
  event_iff check_ab30fc61aa5b_10 e
example : tests check_ab30fc61aa5b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市环城生态区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139e755032518
原文节选
第四十三条（节选）　市规划、国土、建设、林业园林、环保、水务、城管等履行环城生态区保护职责的行政主管部门应当加强对违反本条例行为的监督检查，
正向行为及其限定核对
-/
def check_ab30fc61aa5b_43 : Rule :=
  ⟨"市规划、国土、建设、林业园林、环保、水务、城管等履行环城生态区保护职责的行政主管部门", .duty, none, "加强", "对违反本条例行为的监督检查"⟩
theorem rule_ab30fc61aa5b_43 (e : Evidence) :
    review check_ab30fc61aa5b_43 e = .fulfilled ∨ review check_ab30fc61aa5b_43 e = .exercised ∨
      review check_ab30fc61aa5b_43 e = .prohibited ↔ occurred check_ab30fc61aa5b_43 e :=
  event_iff check_ab30fc61aa5b_43 e
example : tests check_ab30fc61aa5b_43 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1570fd8d04d62
原文节选
第十五条（节选）　生活垃圾处理设施建设用地依法通过划拨取得，未经法定程序，不得改变用途。
禁止行为与对象同案核对
-/
def check_2a90d6335968_15 : Rule :=
  ⟨"生活垃圾处理设施建设用地依法通过划拨取得，未经法定程序，", .ban, none, "改变", "用途"⟩
theorem rule_2a90d6335968_15 (e : Evidence) :
    review check_2a90d6335968_15 e = .fulfilled ∨ review check_2a90d6335968_15 e = .exercised ∨
      review check_2a90d6335968_15 e = .prohibited ↔ occurred check_2a90d6335968_15 e :=
  event_iff check_2a90d6335968_15 e
example : tests check_2a90d6335968_15 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《成都市社区教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128206da46209
原文节选
第二十二条（节选）　本市图书馆、博物馆、美术馆、文化馆、科普场馆、体育场馆、工人文化宫、青少年宫、妇女儿童活动中心等公益性设施应当采取免费或者优惠的方式向社区教育活动开放。
正向行为及其限定核对
-/
def check_946588ca726c_22 : Rule :=
  ⟨"本市图书馆、博物馆、美术馆、文化馆、科普场馆、体育场馆、工人文化宫、青少年宫、妇女儿童活动中心等公益性设施", .duty, none, "采取", "免费或者优惠的方式向社区教育活动开放"⟩
theorem rule_946588ca726c_22 (e : Evidence) :
    review check_946588ca726c_22 e = .fulfilled ∨ review check_946588ca726c_22 e = .exercised ∨
      review check_946588ca726c_22 e = .prohibited ↔ occurred check_946588ca726c_22 e :=
  event_iff check_946588ca726c_22 e
example : tests check_946588ca726c_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市绿色建筑促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b3d4ff73fb7
原文节选
第四十一条（节选）　市和区（市）县人民政府应当加大对绿色建筑的财政资金支持，
正向行为及其限定核对
-/
def check_f0914e60044f_41 : Rule :=
  ⟨"市和区（市）县人民政府", .duty, none, "加大", "对绿色建筑的财政资金支持"⟩
theorem rule_f0914e60044f_41 (e : Evidence) :
    review check_f0914e60044f_41 e = .fulfilled ∨ review check_f0914e60044f_41 e = .exercised ∨
      review check_f0914e60044f_41 e = .prohibited ↔ occurred check_f0914e60044f_41 e :=
  event_iff check_f0914e60044f_41 e
example : tests check_f0914e60044f_41 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1571588cb43b0
原文节选
第十七条（节选）　非居民用户不得擅自停用节水设施、设备和器具，
禁止行为明示修饰语核对
-/
def check_62f076ed3d17_17 : Rule :=
  ⟨"非居民用户", .ban, (some "擅自"), "停用", "节水设施、设备和器具"⟩
theorem rule_62f076ed3d17_17 (e : Evidence) :
    review check_62f076ed3d17_17 e = .fulfilled ∨ review check_62f076ed3d17_17 e = .exercised ∨
      review check_62f076ed3d17_17 e = .prohibited ↔ occurred check_62f076ed3d17_17 e :=
  event_iff check_62f076ed3d17_17 e
example : tests check_62f076ed3d17_17 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .notTriggered, .pending, .notTriggered, .notTriggered] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第九条（节选）　使用进口的计量器具或者进口为设备配套的计量器具，应当符合有关法律、法规规定，
正向行为及其限定核对
-/
def check_0cf9e7f12707_9 : Rule :=
  ⟨"使用进口的计量器具或者进口为设备配套的计量器具，", .duty, none, "符合", "有关法律、法规规定"⟩
theorem rule_0cf9e7f12707_9 (e : Evidence) :
    review check_0cf9e7f12707_9 e = .fulfilled ∨ review check_0cf9e7f12707_9 e = .exercised ∨
      review check_0cf9e7f12707_9 e = .prohibited ↔ occurred check_0cf9e7f12707_9 e :=
  event_iff check_0cf9e7f12707_9 e
example : tests check_0cf9e7f12707_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市计量管理监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288279763b75
原文节选
第二十四条（节选）　本条例所涉及的有关证书在使用有效期内，质量技术监督行政管理部门应当进行年审或者抽查。
正向行为及其限定核对
-/
def check_0cf9e7f12707_24 : Rule :=
  ⟨"本条例所涉及的有关证书在使用有效期内，质量技术监督行政管理部门", .duty, none, "进行", "年审或者抽查"⟩
theorem rule_0cf9e7f12707_24 (e : Evidence) :
    review check_0cf9e7f12707_24 e = .fulfilled ∨ review check_0cf9e7f12707_24 e = .exercised ∨
      review check_0cf9e7f12707_24 e = .prohibited ↔ occurred check_0cf9e7f12707_24 e :=
  event_iff check_0cf9e7f12707_24 e
example : tests check_0cf9e7f12707_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《成都市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175640b4d892efb
原文节选
第八条（节选）　物业服务企业或者其他管理人应当严格落实施工材料机具出入物业服务区域登记制度，
正向行为及其限定核对
-/
def check_f71d83d87f9e_8 : Rule :=
  ⟨"物业服务企业或者其他管理人", .duty, (some "严格"), "落实", "施工材料机具出入物业服务区域登记制度"⟩
theorem rule_f71d83d87f9e_8 (e : Evidence) :
    review check_f71d83d87f9e_8 e = .fulfilled ∨ review check_f71d83d87f9e_8 e = .exercised ∨
      review check_f71d83d87f9e_8 e = .prohibited ↔ occurred check_f71d83d87f9e_8 e :=
  event_iff check_f71d83d87f9e_8 e
example : tests check_f71d83d87f9e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《成都市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd661017a758a56b30a31
原文节选
第十七条（节选）　喷涂有邮政专用标志的邮政车辆和经统一编号和标识的快递车辆，应当符合国家关于道路行驶车辆的标准和通行的有关规定规范行驶，
正向行为及其限定核对
-/
def check_a05e978f9e4b_17 : Rule :=
  ⟨"喷涂有邮政专用标志的邮政车辆和经统一编号和标识的快递车辆，", .duty, none, "符合", "国家关于道路行驶车辆的标准和通行的有关规定规范行驶"⟩
theorem rule_a05e978f9e4b_17 (e : Evidence) :
    review check_a05e978f9e4b_17 e = .fulfilled ∨ review check_a05e978f9e4b_17 e = .exercised ∨
      review check_a05e978f9e4b_17 e = .prohibited ↔ occurred check_a05e978f9e4b_17 e :=
  event_iff check_a05e978f9e4b_17 e
example : tests check_a05e978f9e4b_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
