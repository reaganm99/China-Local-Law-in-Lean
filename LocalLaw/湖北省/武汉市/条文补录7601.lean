import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第三十四条（节选）　风景区管委会应当保护风景名胜资源的自然特性，
正向行为及其限定核对
-/
def check_423e666bec29_34 : Rule :=
  ⟨"风景区管委会", .duty, none, "保护", "风景名胜资源的自然特性"⟩
theorem rule_423e666bec29_34 (e : Evidence) :
    review check_423e666bec29_34 e = .fulfilled ∨ review check_423e666bec29_34 e = .exercised ∨
      review check_423e666bec29_34 e = .prohibited ↔ occurred check_423e666bec29_34 e :=
  event_iff check_423e666bec29_34 e
example : tests check_423e666bec29_34 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市专利管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801785e71ac6902cd
原文节选
第八条（节选）　企业事业单位在研究开发、技术改造和技术进出口工作中，应当进行专利信息跟踪，
正向行为及其限定核对
-/
def check_fdfd0380d46d_8 : Rule :=
  ⟨"企业事业单位在研究开发、技术改造和技术进出口工作中，", .duty, none, "进行", "专利信息跟踪"⟩
theorem rule_fdfd0380d46d_8 (e : Evidence) :
    review check_fdfd0380d46d_8 e = .fulfilled ∨ review check_fdfd0380d46d_8 e = .exercised ∨
      review check_fdfd0380d46d_8 e = .prohibited ↔ occurred check_fdfd0380d46d_8 e :=
  event_iff check_fdfd0380d46d_8 e
example : tests check_fdfd0380d46d_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市中小学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804992c4638
原文节选
第二十三条（节选）　学校配置、使用和管理校车，应当符合《湖北省校车交通安全管理办法》的规定保障学生乘坐安全。
正向行为及其限定核对
-/
def check_7833e3d77cd0_23 : Rule :=
  ⟨"学校配置、使用和管理校车，", .duty, none, "符合", "《湖北省校车交通安全管理办法》的规定保障学生乘坐安全"⟩
theorem rule_7833e3d77cd0_23 (e : Evidence) :
    review check_7833e3d77cd0_23 e = .fulfilled ∨ review check_7833e3d77cd0_23 e = .exercised ∨
      review check_7833e3d77cd0_23 e = .prohibited ↔ occurred check_7833e3d77cd0_23 e :=
  event_iff check_7833e3d77cd0_23 e
example : tests check_7833e3d77cd0_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019095876f1f1ebf
原文节选
第六条（节选）　街道办事处、乡镇人民政府应当做好辖区内住房租赁的日常监督管理。
正向行为及其限定核对
-/
def check_6d3113ccfabc_6 : Rule :=
  ⟨"街道办事处、乡镇人民政府", .duty, none, "做好", "辖区内住房租赁的日常监督管理"⟩
theorem rule_6d3113ccfabc_6 (e : Evidence) :
    review check_6d3113ccfabc_6 e = .fulfilled ∨ review check_6d3113ccfabc_6 e = .exercised ∨
      review check_6d3113ccfabc_6 e = .prohibited ↔ occurred check_6d3113ccfabc_6 e :=
  event_iff check_6d3113ccfabc_6 e
example : tests check_6d3113ccfabc_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc01822384657f2eb9
原文节选
第八条（节选）　有关部门对中标单位必须提供招标时确定的资助或者其他条件。
正向行为及其限定核对
-/
def check_ce65f8a77d3f_8 : Rule :=
  ⟨"有关部门对中标单位", .duty, none, "提供", "招标时确定的资助或者其他条件"⟩
theorem rule_ce65f8a77d3f_8 (e : Evidence) :
    review check_ce65f8a77d3f_8 e = .fulfilled ∨ review check_ce65f8a77d3f_8 e = .exercised ∨
      review check_ce65f8a77d3f_8 e = .prohibited ↔ occurred check_ce65f8a77d3f_8 e :=
  event_iff check_ce65f8a77d3f_8 e
example : tests check_ce65f8a77d3f_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019ab8fe1750623d
原文节选
第十九条（节选）　个人申请办理养犬登记，应当符合具有完全民事行为能力、在本市有固定住所并且独户居住等条件，
正向行为及其限定核对
-/
def check_c6901a439bd2_19 : Rule :=
  ⟨"个人申请办理养犬登记，", .duty, none, "符合", "具有完全民事行为能力、在本市有固定住所并且独户居住等条件"⟩
theorem rule_c6901a439bd2_19 (e : Evidence) :
    review check_c6901a439bd2_19 e = .fulfilled ∨ review check_c6901a439bd2_19 e = .exercised ∨
      review check_c6901a439bd2_19 e = .prohibited ↔ occurred check_c6901a439bd2_19 e :=
  event_iff check_c6901a439bd2_19 e
example : tests check_c6901a439bd2_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a2f70949a0106
原文节选
第十二条（节选）　人大街道工委的工作经费，应当列入财政预算。
正向行为及其限定核对
-/
def check_e756dbbe1a81_12 : Rule :=
  ⟨"人大街道工委的工作经费，", .duty, none, "列入", "财政预算"⟩
theorem rule_e756dbbe1a81_12 (e : Evidence) :
    review check_e756dbbe1a81_12 e = .fulfilled ∨ review check_e756dbbe1a81_12 e = .exercised ∨
      review check_e756dbbe1a81_12 e = .prohibited ↔ occurred check_e756dbbe1a81_12 e :=
  event_iff check_e756dbbe1a81_12 e
example : tests check_e756dbbe1a81_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第三十七条（节选）　对优秀历史建筑进行维修或者装饰装修，应当符合保护图则的要求，
正向行为及其限定核对
-/
def check_a8199ea501d2_37 : Rule :=
  ⟨"对优秀历史建筑进行维修或者装饰装修，", .duty, none, "符合", "保护图则的要求"⟩
theorem rule_a8199ea501d2_37 (e : Evidence) :
    review check_a8199ea501d2_37 e = .fulfilled ∨ review check_a8199ea501d2_37 e = .exercised ∨
      review check_a8199ea501d2_37 e = .prohibited ↔ occurred check_a8199ea501d2_37 e :=
  event_iff check_a8199ea501d2_37 e
example : tests check_a8199ea501d2_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdf2c3b2cf3
原文节选
第十七条（节选）　长江大桥、黄鹤楼、南岸嘴等城市标志性景观节点周边，应当规划建设控制地带，
正向行为及其限定核对
-/
def check_052e8e0f0cf3_17 : Rule :=
  ⟨"长江大桥、黄鹤楼、南岸嘴等城市标志性景观节点周边，", .duty, none, "规划", "建设控制地带"⟩
theorem rule_052e8e0f0cf3_17 (e : Evidence) :
    review check_052e8e0f0cf3_17 e = .fulfilled ∨ review check_052e8e0f0cf3_17 e = .exercised ∨
      review check_052e8e0f0cf3_17 e = .prohibited ↔ occurred check_052e8e0f0cf3_17 e :=
  event_iff check_052e8e0f0cf3_17 e
example : tests check_052e8e0f0cf3_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市城市公共客运交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcf2bda277a
原文节选
第二十四条（节选）　乘客应当自觉遵守城市公共客运交通乘坐规则，
正向行为及其限定核对
-/
def check_1af9c50b099a_24 : Rule :=
  ⟨"乘客", .duty, (some "自觉"), "遵守", "城市公共客运交通乘坐规则"⟩
theorem rule_1af9c50b099a_24 (e : Evidence) :
    review check_1af9c50b099a_24 e = .fulfilled ∨ review check_1af9c50b099a_24 e = .exercised ∨
      review check_1af9c50b099a_24 e = .prohibited ↔ occurred check_1af9c50b099a_24 e :=
  event_iff check_1af9c50b099a_24 e
example : tests check_1af9c50b099a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第二十九条（节选）　城市桥梁、隧道养护维修的专用车辆，应当使用统一标志；
正向行为及其限定核对
-/
def check_3bfa5491c2b0_29 : Rule :=
  ⟨"城市桥梁、隧道养护维修的专用车辆，", .duty, none, "使用", "统一标志"⟩
theorem rule_3bfa5491c2b0_29 (e : Evidence) :
    review check_3bfa5491c2b0_29 e = .fulfilled ∨ review check_3bfa5491c2b0_29 e = .exercised ∨
      review check_3bfa5491c2b0_29 e = .prohibited ↔ occurred check_3bfa5491c2b0_29 e :=
  event_iff check_3bfa5491c2b0_29 e
example : tests check_3bfa5491c2b0_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478e4d140779
原文节选
第三十五条（节选）　永久性绿地应当纳入本市生态底线区进行控制和管理。
正向行为及其限定核对
-/
def check_141d63126827_35 : Rule :=
  ⟨"永久性绿地", .duty, none, "纳入", "本市生态底线区进行控制和管理"⟩
theorem rule_141d63126827_35 (e : Evidence) :
    review check_141d63126827_35 e = .fulfilled ∨ review check_141d63126827_35 e = .exercised ∨
      review check_141d63126827_35 e = .prohibited ↔ occurred check_141d63126827_35 e :=
  event_iff check_141d63126827_35 e
example : tests check_141d63126827_35 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478e0a2479a5
原文节选
第二十九条（节选）　经营洗浴、游泳、水上娱乐、洗车等耗水量高的行业的非居民用水户以及以水为原料生产饮料、纯净水等产品的非居民用水户应当安装节约用水设施或者采用符合国家规定的节水工艺，
正向行为及其限定核对
-/
def check_6282b8a740fe_29 : Rule :=
  ⟨"经营洗浴、游泳、水上娱乐、洗车等耗水量高的行业的非居民用水户以及以水为原料生产饮料、纯净水等产品的非居民用水户", .duty, none, "安装", "节约用水设施或者采用符合国家规定的节水工艺"⟩
theorem rule_6282b8a740fe_29 (e : Evidence) :
    review check_6282b8a740fe_29 e = .fulfilled ∨ review check_6282b8a740fe_29 e = .exercised ∨
      review check_6282b8a740fe_29 e = .prohibited ↔ occurred check_6282b8a740fe_29 e :=
  event_iff check_6282b8a740fe_29 e
example : tests check_6282b8a740fe_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市实施《中华人民共和国循环经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478cd57a7948
原文节选
第二十三条（节选）　市容环卫、园林绿化等公共事业用水，应当实行装表计量计价，
正向行为及其限定核对
-/
def check_f13be06f7fe1_23 : Rule :=
  ⟨"市容环卫、园林绿化等公共事业用水，", .duty, none, "实行", "装表计量计价"⟩
theorem rule_f13be06f7fe1_23 (e : Evidence) :
    review check_f13be06f7fe1_23 e = .fulfilled ∨ review check_f13be06f7fe1_23 e = .exercised ∨
      review check_f13be06f7fe1_23 e = .prohibited ↔ occurred check_f13be06f7fe1_23 e :=
  event_iff check_f13be06f7fe1_23 e
example : tests check_f13be06f7fe1_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第十条（节选）　对维护残疾人合法权益、发展残疾人事业做出突出贡献的单位和个人以及在经济社会发展中做出显著成绩的残疾人，市、区人民政府应当给予褒扬激励。
正向行为及其限定核对
-/
def check_088f7da97324_10 : Rule :=
  ⟨"对维护残疾人合法权益、发展残疾人事业做出突出贡献的单位和个人以及在经济社会发展中做出显著成绩的残疾人，市、区人民政府", .duty, none, "给予", "褒扬激励"⟩
theorem rule_088f7da97324_10 (e : Evidence) :
    review check_088f7da97324_10 e = .fulfilled ∨ review check_088f7da97324_10 e = .exercised ∨
      review check_088f7da97324_10 e = .prohibited ↔ occurred check_088f7da97324_10 e :=
  event_iff check_088f7da97324_10 e
example : tests check_088f7da97324_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十七条（节选）　科技、文化、体育等主管部门和残疾人联合会应当帮助残疾人参加各种科学、文化、体育、娱乐活动，
正向行为及其限定核对
-/
def check_088f7da97324_37 : Rule :=
  ⟨"科技、文化、体育等主管部门和残疾人联合会", .duty, none, "帮助", "残疾人参加各种科学、文化、体育、娱乐活动"⟩
theorem rule_088f7da97324_37 (e : Evidence) :
    review check_088f7da97324_37 e = .fulfilled ∨ review check_088f7da97324_37 e = .exercised ∨
      review check_088f7da97324_37 e = .prohibited ↔ occurred check_088f7da97324_37 e :=
  event_iff check_088f7da97324_37 e
example : tests check_088f7da97324_37 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830004f12531d
原文节选
第三十八条（节选）　对无固定收入的残疾人，组织者应当给予适当补助。
正向行为及其限定核对
-/
def check_088f7da97324_38 : Rule :=
  ⟨"对无固定收入的残疾人，组织者", .duty, none, "给予", "适当补助"⟩
theorem rule_088f7da97324_38 (e : Evidence) :
    review check_088f7da97324_38 e = .fulfilled ∨ review check_088f7da97324_38 e = .exercised ∨
      review check_088f7da97324_38 e = .prohibited ↔ occurred check_088f7da97324_38 e :=
  event_iff check_088f7da97324_38 e
example : tests check_088f7da97324_38 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十六条（节选）　红十字会与不具有公开募捐资格的组织或者个人合作开展公开募捐活动的，应当依法签订书面合作协议，
正向行为及其限定核对
-/
def check_40b5b63a820c_16 : Rule :=
  ⟨"红十字会与不具有公开募捐资格的组织或者个人合作开展公开募捐活动的，", .duty, (some "依法"), "签订", "书面合作协议"⟩
theorem rule_40b5b63a820c_16 (e : Evidence) :
    review check_40b5b63a820c_16 e = .fulfilled ∨ review check_40b5b63a820c_16 e = .exercised ∨
      review check_40b5b63a820c_16 e = .prohibited ↔ occurred check_40b5b63a820c_16 e :=
  event_iff check_40b5b63a820c_16 e
example : tests check_40b5b63a820c_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《武汉市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fff3b1a5090
原文节选
第二十四条（节选）　在本市行政区域内从事客运出租汽车服务的驾驶员，应当依法取得从业资格证。
正向行为及其限定核对
-/
def check_4def67cc9945_24 : Rule :=
  ⟨"在本市行政区域内从事客运出租汽车服务的驾驶员，", .duty, (some "依法"), "取得", "从业资格证"⟩
theorem rule_4def67cc9945_24 (e : Evidence) :
    review check_4def67cc9945_24 e = .fulfilled ∨ review check_4def67cc9945_24 e = .exercised ∨
      review check_4def67cc9945_24 e = .prohibited ↔ occurred check_4def67cc9945_24 e :=
  event_iff check_4def67cc9945_24 e
example : tests check_4def67cc9945_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《武汉市少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810460650a1
原文节选
第三十一条（节选）　任何组织和个人不得强制少数民族公民信仰宗教或不信仰宗教，
禁止行为与对象同案核对
-/
def check_99f506cd5744_31 : Rule :=
  ⟨"任何组织和个人", .ban, none, "强制", "少数民族公民信仰宗教或不信仰宗教"⟩
theorem rule_99f506cd5744_31 (e : Evidence) :
    review check_99f506cd5744_31 e = .fulfilled ∨ review check_99f506cd5744_31 e = .exercised ∨
      review check_99f506cd5744_31 e = .prohibited ↔ occurred check_99f506cd5744_31 e :=
  event_iff check_99f506cd5744_31 e
example : tests check_99f506cd5744_31 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第九条（节选）　企业、事业单位、机关和其他单位应当支持职工组建工会，
正向行为及其限定核对
-/
def check_045fd4103b9f_9 : Rule :=
  ⟨"企业、事业单位、机关和其他单位", .duty, none, "支持", "职工组建工会"⟩
theorem rule_045fd4103b9f_9 (e : Evidence) :
    review check_045fd4103b9f_9 e = .fulfilled ∨ review check_045fd4103b9f_9 e = .exercised ∨
      review check_045fd4103b9f_9 e = .prohibited ↔ occurred check_045fd4103b9f_9 e :=
  event_iff check_045fd4103b9f_9 e
example : tests check_045fd4103b9f_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c9fde7946
原文节选
第二十三条（节选）　在本市行驶的机动车船应当保持整洁和外观良好，
正向行为及其限定核对
-/
def check_9ac0f760eb03_23 : Rule :=
  ⟨"在本市行驶的机动车船", .duty, none, "保持", "整洁和外观良好"⟩
theorem rule_9ac0f760eb03_23 (e : Evidence) :
    review check_9ac0f760eb03_23 e = .fulfilled ∨ review check_9ac0f760eb03_23 e = .exercised ∨
      review check_9ac0f760eb03_23 e = .prohibited ↔ occurred check_9ac0f760eb03_23 e :=
  event_iff check_9ac0f760eb03_23 e
example : tests check_9ac0f760eb03_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市府澴河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bfd1dbb7ffa
原文节选
第九条（节选）　府澴河流域产业发展和建设项目、重要基础设施布局的相关规划或者实施方案，应当符合流域综合治理和统筹发展规划、国土空间规划，
正向行为及其限定核对
-/
def check_adeab8e113c9_9 : Rule :=
  ⟨"府澴河流域产业发展和建设项目、重要基础设施布局的相关规划或者实施方案，", .duty, none, "符合", "流域综合治理和统筹发展规划、国土空间规划"⟩
theorem rule_adeab8e113c9_9 (e : Evidence) :
    review check_adeab8e113c9_9 e = .fulfilled ∨ review check_adeab8e113c9_9 e = .exercised ∨
      review check_adeab8e113c9_9 e = .prohibited ↔ occurred check_adeab8e113c9_9 e :=
  event_iff check_adeab8e113c9_9 e
example : tests check_adeab8e113c9_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第四十八条（节选）　街道办事处、乡（镇）人民政府应当确定专人担任房屋安全管理员，
正向行为及其限定核对
-/
def check_de65460be91e_48 : Rule :=
  ⟨"街道办事处、乡（镇）人民政府", .duty, none, "确定", "专人担任房屋安全管理员"⟩
theorem rule_de65460be91e_48 (e : Evidence) :
    review check_de65460be91e_48 e = .fulfilled ∨ review check_de65460be91e_48 e = .exercised ∨
      review check_de65460be91e_48 e = .prohibited ↔ occurred check_de65460be91e_48 e :=
  event_iff check_de65460be91e_48 e
example : tests check_de65460be91e_48 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市托育服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191e96a31df4e95
原文节选
第三条（节选）　婴幼儿父母或者其他监护人应当依法履行抚养婴幼儿的责任，
正向行为及其限定核对
-/
def check_a361da0f0272_3 : Rule :=
  ⟨"婴幼儿父母或者其他监护人", .duty, (some "依法"), "履行", "抚养婴幼儿的责任"⟩
theorem rule_a361da0f0272_3 (e : Evidence) :
    review check_a361da0f0272_3 e = .fulfilled ∨ review check_a361da0f0272_3 e = .exercised ∨
      review check_a361da0f0272_3 e = .prohibited ↔ occurred check_a361da0f0272_3 e :=
  event_iff check_a361da0f0272_3 e
example : tests check_a361da0f0272_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第八条（节选）　旅游观光应当尊重当地风俗习惯，
正向行为及其限定核对
-/
def check_5d0326d43d71_8 : Rule :=
  ⟨"旅游观光", .duty, none, "尊重", "当地风俗习惯"⟩
theorem rule_5d0326d43d71_8 (e : Evidence) :
    review check_5d0326d43d71_8 e = .fulfilled ∨ review check_5d0326d43d71_8 e = .exercised ∨
      review check_5d0326d43d71_8 e = .prohibited ↔ occurred check_5d0326d43d71_8 e :=
  event_iff check_5d0326d43d71_8 e
example : tests check_5d0326d43d71_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a42834ba5
原文节选
第四十六条（节选）　旅游经营者组织、接待老年人、未成年人、残疾人等旅游者，应当采取相应的安全保障措施。
正向行为及其限定核对
-/
def check_8ae7d6606ffe_46 : Rule :=
  ⟨"旅游经营者组织、接待老年人、未成年人、残疾人等旅游者，", .duty, none, "采取", "相应的安全保障措施"⟩
theorem rule_8ae7d6606ffe_46 (e : Evidence) :
    review check_8ae7d6606ffe_46 e = .fulfilled ∨ review check_8ae7d6606ffe_46 e = .exercised ∨
      review check_8ae7d6606ffe_46 e = .prohibited ↔ occurred check_8ae7d6606ffe_46 e :=
  event_iff check_8ae7d6606ffe_46 e
example : tests check_8ae7d6606ffe_46 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb61557842016156912bd4022e
原文节选
第六条（节选）　父母或者其他监护人应当依法履行对未成年人的监护职责和抚养义务，
正向行为及其限定核对
-/
def check_486b456528a5_6 : Rule :=
  ⟨"父母或者其他监护人", .duty, (some "依法"), "履行", "对未成年人的监护职责和抚养义务"⟩
theorem rule_486b456528a5_6 (e : Evidence) :
    review check_486b456528a5_6 e = .fulfilled ∨ review check_486b456528a5_6 e = .exercised ∨
      review check_486b456528a5_6 e = .prohibited ↔ occurred check_486b456528a5_6 e :=
  event_iff check_486b456528a5_6 e
example : tests check_486b456528a5_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《武汉市法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017862232d850811
原文节选
第十一条（节选）　公民申请法律援助的事项属于诉讼事项的，应当符合人民法院的立案条件，
正向行为及其限定核对
-/
def check_f08b8d734dc0_11 : Rule :=
  ⟨"公民申请法律援助的事项属于诉讼事项的，", .duty, none, "符合", "人民法院的立案条件"⟩
theorem rule_f08b8d734dc0_11 (e : Evidence) :
    review check_f08b8d734dc0_11 e = .fulfilled ∨ review check_f08b8d734dc0_11 e = .exercised ∨
      review check_f08b8d734dc0_11 e = .prohibited ↔ occurred check_f08b8d734dc0_11 e :=
  event_iff check_f08b8d734dc0_11 e
example : tests check_f08b8d734dc0_11 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc018223679d972326
原文节选
第十二条（节选）　建立地理信息系统或者建立与地理信息系统有关的其他信息系统，应当采用本市统一的基础地理信息数据。
正向行为及其限定核对
-/
def check_b34aa2023799_12 : Rule :=
  ⟨"建立地理信息系统或者建立与地理信息系统有关的其他信息系统，", .duty, none, "采用", "本市统一的基础地理信息数据"⟩
theorem rule_b34aa2023799_12 (e : Evidence) :
    review check_b34aa2023799_12 e = .fulfilled ∨ review check_b34aa2023799_12 e = .exercised ∨
      review check_b34aa2023799_12 e = .prohibited ↔ occurred check_b34aa2023799_12 e :=
  event_iff check_b34aa2023799_12 e
example : tests check_b34aa2023799_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《武汉市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982ffee9b7507a
原文节选
第十一条（节选）　城市规划确定的轨道交通及其配套设施用地，未经法定程序不得改变用途。
禁止行为与对象同案核对
-/
def check_172e9ad8f38b_11 : Rule :=
  ⟨"城市规划确定的轨道交通及其配套设施用地，未经法定程序", .ban, none, "改变", "用途"⟩
theorem rule_172e9ad8f38b_11 (e : Evidence) :
    review check_172e9ad8f38b_11 e = .fulfilled ∨ review check_172e9ad8f38b_11 e = .exercised ∨
      review check_172e9ad8f38b_11 e = .prohibited ↔ occurred check_172e9ad8f38b_11 e :=
  event_iff check_172e9ad8f38b_11 e
example : tests check_172e9ad8f38b_11 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
