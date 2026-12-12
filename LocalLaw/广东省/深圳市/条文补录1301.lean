import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十二条（节选）　市人大常委会组成人员不得担任国家行政机关、监察机关、审判机关和检察机关的职务；
直接禁止行为
-/
def check_35651e14deb9_12 : Rule := ⟨.direct, "市人大常委会组成人员", "", "担任国家行政机关、监察机关、审判机关和检察机关的职务"⟩
theorem rule_35651e14deb9_12 (e : Evidence) :
    review check_35651e14deb9_12 e = .conflict ↔ conflictFacts check_35651e14deb9_12 e :=
  conflict_iff check_35651e14deb9_12 e
example : tests check_35651e14deb9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第七条（节选）　列入住房保障土地储备的用地，非经法定程序不得改变用地功能。
直接禁止行为
-/
def check_7257f4aa1490_7 : Rule := ⟨.direct, "列入住房保障土地储备的用地，非经法定程序", "", "改变用地功能"⟩
theorem rule_7257f4aa1490_7 (e : Evidence) :
    review check_7257f4aa1490_7 e = .conflict ↔ conflictFacts check_7257f4aa1490_7 e :=
  conflict_iff check_7257f4aa1490_7 e
example : tests check_7257f4aa1490_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十一条（节选）　经营者享有依法独立经营管理的权利，国家机关、社会团体和其他组织不得非法干预其正常经营活动。
直接禁止行为
-/
def check_0549520b35d8_21 : Rule := ⟨.direct, "经营者享有依法独立经营管理的权利，国家机关、社会团体和其他组织", "", "非法干预其正常经营活动"⟩
theorem rule_0549520b35d8_21 (e : Evidence) :
    review check_0549520b35d8_21 e = .conflict ↔ conflictFacts check_0549520b35d8_21 e :=
  conflict_iff check_0549520b35d8_21 e
example : tests check_0549520b35d8_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市公用事业特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ef65662f37
原文节选
第二十八条（节选）　经营者不得擅自改变公用设施的功能和用途。
擅自行为限制
-/
def check_0549520b35d8_28 : Rule := ⟨.unilateral, "经营者", "擅自", "改变公用设施的功能和用途"⟩
theorem rule_0549520b35d8_28 (e : Evidence) :
    review check_0549520b35d8_28 e = .conflict ↔ conflictFacts check_0549520b35d8_28 e :=
  conflict_iff check_0549520b35d8_28 e
example : tests check_0549520b35d8_28 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三十条（节选）　禁止在住宅区、写字楼设立犬只养殖、销售场所。
直接禁止行为
-/
def check_34e6d804f432_30 : Rule := ⟨.direct, "", "", "在住宅区、写字楼设立犬只养殖、销售场所"⟩
theorem rule_34e6d804f432_30 (e : Evidence) :
    review check_34e6d804f432_30 e = .conflict ↔ conflictFacts check_34e6d804f432_30 e :=
  conflict_iff check_34e6d804f432_30 e
example : tests check_34e6d804f432_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第三十一条（节选）　禁止冒用、涂改、伪造、买卖与养犬和从事犬只经营活动相关的证件、证明。
直接禁止行为
-/
def check_34e6d804f432_31 : Rule := ⟨.direct, "", "", "冒用、涂改、伪造、买卖与养犬和从事犬只经营活动相关的证件、证明"⟩
theorem rule_34e6d804f432_31 (e : Evidence) :
    review check_34e6d804f432_31 e = .conflict ↔ conflictFacts check_34e6d804f432_31 e :=
  conflict_iff check_34e6d804f432_31 e
example : tests check_34e6d804f432_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市学校安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285562dc14c7
原文节选
第二十条（节选）　学校周边区域不得设立电子游戏场所、网吧。
直接禁止行为
-/
def check_63f3a9233628_20 : Rule := ⟨.direct, "学校周边区域", "", "设立电子游戏场所、网吧"⟩
theorem rule_63f3a9233628_20 (e : Evidence) :
    review check_63f3a9233628_20 e = .conflict ↔ conflictFacts check_63f3a9233628_20 e :=
  conflict_iff check_63f3a9233628_20 e
example : tests check_63f3a9233628_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f851c7f01
原文节选
第三条（节选）　用人单位、其他组织和个人不得阻挠和限制。
直接禁止行为
-/
def check_9e380eab44db_3 : Rule := ⟨.direct, "用人单位、其他组织和个人", "", "阻挠和限制"⟩
theorem rule_9e380eab44db_3 (e : Evidence) :
    review check_9e380eab44db_3 e = .conflict ↔ conflictFacts check_9e380eab44db_3 e :=
  conflict_iff check_9e380eab44db_3 e
example : tests check_9e380eab44db_3 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第十九条（节选）　禁止采用砌筑式用房和围挡。
直接禁止行为
-/
def check_520bbccb31f3_19 : Rule := ⟨.direct, "", "", "采用砌筑式用房和围挡"⟩
theorem rule_520bbccb31f3_19 (e : Evidence) :
    review check_520bbccb31f3_19 e = .conflict ↔ conflictFacts check_520bbccb31f3_19 e :=
  conflict_iff check_520bbccb31f3_19 e
example : tests check_520bbccb31f3_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市建筑废弃物减排与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018e88e7bf9707fd
原文节选
第三十一条（节选）　禁止将建筑废弃物混入生活垃圾。
直接禁止行为
-/
def check_520bbccb31f3_31 : Rule := ⟨.direct, "", "", "将建筑废弃物混入生活垃圾"⟩
theorem rule_520bbccb31f3_31 (e : Evidence) :
    review check_520bbccb31f3_31 e = .conflict ↔ conflictFacts check_520bbccb31f3_31 e :=
  conflict_iff check_520bbccb31f3_31 e
example : tests check_520bbccb31f3_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e954da68f3384
原文节选
第四十四条（节选）　检测单位不得伪造检测数据和检测结论。
直接禁止行为
-/
def check_0fff5969e256_44 : Rule := ⟨.direct, "检测单位", "", "伪造检测数据和检测结论"⟩
theorem rule_0fff5969e256_44 (e : Evidence) :
    review check_0fff5969e256_44 e = .conflict ↔ conflictFacts check_0fff5969e256_44 e :=
  conflict_iff check_0fff5969e256_44 e
example : tests check_0fff5969e256_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第二十八条（节选）　禁止在航道、港池、掉头区、警戒区、避航区、锚地、推荐航线内进行养殖、捕捞作业。
直接禁止行为
-/
def check_160e86615b3c_28 : Rule := ⟨.direct, "", "", "在航道、港池、掉头区、警戒区、避航区、锚地、推荐航线内进行养殖、捕捞作业"⟩
theorem rule_160e86615b3c_28 (e : Evidence) :
    review check_160e86615b3c_28 e = .conflict ↔ conflictFacts check_160e86615b3c_28 e :=
  conflict_iff check_160e86615b3c_28 e
example : tests check_160e86615b3c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十二条（节选）　禁止使用海上交通安全通信频率、频道进行与海上交通安全无关的交流。
直接禁止行为
-/
def check_160e86615b3c_32 : Rule := ⟨.direct, "", "", "使用海上交通安全通信频率、频道进行与海上交通安全无关的交流"⟩
theorem rule_160e86615b3c_32 (e : Evidence) :
    review check_160e86615b3c_32 e = .conflict ↔ conflictFacts check_160e86615b3c_32 e :=
  conflict_iff check_160e86615b3c_32 e
example : tests check_160e86615b3c_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7b47f16ad
原文节选
第九条（节选）　委托机关及其他组织和个人不得对价格鉴证人的鉴证活动进行干预。
直接禁止行为
-/
def check_ea2de79a9e9e_9 : Rule := ⟨.direct, "委托机关及其他组织和个人", "", "对价格鉴证人的鉴证活动进行干预"⟩
theorem rule_ea2de79a9e9e_9 (e : Evidence) :
    review check_ea2de79a9e9e_9 e = .conflict ↔ conflictFacts check_ea2de79a9e9e_9 e :=
  conflict_iff check_ea2de79a9e9e_9 e
example : tests check_ea2de79a9e9e_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市生态公益林条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bdbe62fa53112
原文节选
第十五条（节选）　禁止在生态公益林区从事开垦、采石、采砂、采土、采种、采脂、开矿、砍柴、放牧、狩猎、修建墓地以及其他毁林行为。
直接禁止行为
-/
def check_19e478816fca_15 : Rule := ⟨.direct, "", "", "在生态公益林区从事开垦、采石、采砂、采土、采种、采脂、开矿、砍柴、放牧、狩猎、修建墓地以及其他毁林行为"⟩
theorem rule_19e478816fca_15 (e : Evidence) :
    review check_19e478816fca_15 e = .conflict ↔ conflictFacts check_19e478816fca_15 e :=
  conflict_iff check_19e478816fca_15 e
example : tests check_19e478816fca_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第七条（节选）　禁止任何组织和个人私设畜屠宰场（点）、非法屠宰畜。
直接禁止行为
-/
def check_202d958cc967_7 : Rule := ⟨.direct, "", "", "任何组织和个人私设畜屠宰场（点）、非法屠宰畜"⟩
theorem rule_202d958cc967_7 (e : Evidence) :
    review check_202d958cc967_7 e = .conflict ↔ conflictFacts check_202d958cc967_7 e :=
  conflict_iff check_202d958cc967_7 e
example : tests check_202d958cc967_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第十三条（节选）　禁止屠宰和随地弃置死畜。
直接禁止行为
-/
def check_202d958cc967_13 : Rule := ⟨.direct, "", "", "屠宰和随地弃置死畜"⟩
theorem rule_202d958cc967_13 (e : Evidence) :
    review check_202d958cc967_13 e = .conflict ↔ conflictFacts check_202d958cc967_13 e :=
  conflict_iff check_202d958cc967_13 e
example : tests check_202d958cc967_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市畜禽屠宰与检疫检验管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740acd5e7252b7
原文节选
第十四条（节选）　禁止购销或者屠宰含有盐酸克伦特罗及其他有害成分的畜。
直接禁止行为
-/
def check_202d958cc967_14 : Rule := ⟨.direct, "", "", "购销或者屠宰含有盐酸克伦特罗及其他有害成分的畜"⟩
theorem rule_202d958cc967_14 (e : Evidence) :
    review check_202d958cc967_14 e = .conflict ↔ conflictFacts check_202d958cc967_14 e :=
  conflict_iff check_202d958cc967_14 e
example : tests check_202d958cc967_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十条（节选）　广告主、广告经营者、广告发布者在广告设计、制作、代理、发布活动中不得侵犯深圳大运会知识产权。
直接禁止行为
-/
def check_dfaa6934c8e3_10 : Rule := ⟨.direct, "广告主、广告经营者、广告发布者在广告设计、制作、代理、发布活动中", "", "侵犯深圳大运会知识产权"⟩
theorem rule_dfaa6934c8e3_10 (e : Evidence) :
    review check_dfaa6934c8e3_10 e = .conflict ↔ conflictFacts check_dfaa6934c8e3_10 e :=
  conflict_iff check_dfaa6934c8e3_10 e
example : tests check_dfaa6934c8e3_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十五条（节选）　职业训练机构从事收费性职业训练服务，不得违反价格主管部门的规定。
直接禁止行为
-/
def check_7dfff63d680e_15 : Rule := ⟨.direct, "职业训练机构从事收费性职业训练服务，", "", "违反价格主管部门的规定"⟩
theorem rule_7dfff63d680e_15 (e : Evidence) :
    review check_7dfff63d680e_15 e = .conflict ↔ conflictFacts check_7dfff63d680e_15 e :=
  conflict_iff check_7dfff63d680e_15 e
example : tests check_7dfff63d680e_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第二十一条（节选）　用人单位对其员工进行的职业训练和其他组织举办的公益性职业训练，不得收取任何费用。
直接禁止行为
-/
def check_7dfff63d680e_21 : Rule := ⟨.direct, "用人单位对其员工进行的职业训练和其他组织举办的公益性职业训练，", "", "收取任何费用"⟩
theorem rule_7dfff63d680e_21 (e : Evidence) :
    review check_7dfff63d680e_21 e = .conflict ↔ conflictFacts check_7dfff63d680e_21 e :=
  conflict_iff check_7dfff63d680e_21 e
example : tests check_7dfff63d680e_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十五条（节选）　禁止生产、销售和使用国家、省、市明令淘汰的技术落后、耗水量高的工艺、设备和产品。
直接禁止行为
-/
def check_cbe905faf8ac_35 : Rule := ⟨.direct, "", "", "生产、销售和使用国家、省、市明令淘汰的技术落后、耗水量高的工艺、设备和产品"⟩
theorem rule_cbe905faf8ac_35 (e : Evidence) :
    review check_cbe905faf8ac_35 e = .conflict ↔ conflictFacts check_cbe905faf8ac_35 e :=
  conflict_iff check_cbe905faf8ac_35 e
example : tests check_cbe905faf8ac_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《深圳市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cce5fc526e4
原文节选
第三十七条（节选）　用水实行计量收费，禁止实行用水包费制。
直接禁止行为
-/
def check_cbe905faf8ac_37 : Rule := ⟨.direct, "用水实行计量收费，", "", "实行用水包费制"⟩
theorem rule_cbe905faf8ac_37 (e : Evidence) :
    review check_cbe905faf8ac_37 e = .conflict ↔ conflictFacts check_cbe905faf8ac_37 e :=
  conflict_iff check_cbe905faf8ac_37 e
example : tests check_cbe905faf8ac_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
