import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《桂林市会仙喀斯特国家湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a5b59533c3a
原文节选
第十三条（节选）　法律法规对湿地保护已有规定的，从其规定。
已有规定转致核对
-/
def check_1cfadcd1bf7d_13 : Rule := ⟨"", "法律法规对湿地保护", "已有规定", .existing⟩
theorem rule_1cfadcd1bf7d_13 (e : Evidence) :
    review check_1cfadcd1bf7d_13 e = .refer ↔ directs check_1cfadcd1bf7d_13 e :=
  refer_iff check_1cfadcd1bf7d_13 e
example : tests check_1cfadcd1bf7d_13 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181813cacea01814820aac43a6e
原文节选
第二条（节选）　军犬、警犬以及动物园、专业表演团体、科研机构等单位因特殊需要饲养的犬只的管理，其他法律法规有规定的，从其规定。
已有规定转致核对
-/
def check_01e2342ef382_2 : Rule := ⟨"军犬、警犬以及动物园、专业表演团体、科研机构等单位因特殊需要饲养的犬只的管理，", "其他法律法规", "有规定", .existing⟩
theorem rule_01e2342ef382_2 (e : Evidence) :
    review check_01e2342ef382_2 e = .refer ↔ directs check_01e2342ef382_2 e :=
  refer_iff check_01e2342ef382_2 e
example : tests check_01e2342ef382_2 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市喀斯特景观资源可持续利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df0fb7bfe2a92
原文节选
第二十七条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_1b515a7a18f3_27 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_1b515a7a18f3_27 (e : Evidence) :
    review check_1b515a7a18f3_27 e = .refer ↔ directs check_1b515a7a18f3_27 e :=
  refer_iff check_1b515a7a18f3_27 e
example : tests check_1b515a7a18f3_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176abf1c6033687
原文节选
第二十七条（节选）　违反本条例规定的，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_086cb1fe16be_27 : Rule := ⟨"违反本条例规定的，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_086cb1fe16be_27 (e : Evidence) :
    review check_086cb1fe16be_27 e = .refer ↔ directs check_086cb1fe16be_27 e :=
  refer_iff check_086cb1fe16be_27 e
example : tests check_086cb1fe16be_27 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第三十条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_745aa61d92a0_30 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_745aa61d92a0_30 (e : Evidence) :
    review check_745aa61d92a0_30 e = .refer ↔ directs check_745aa61d92a0_30 e :=
  refer_iff check_745aa61d92a0_30 e
example : tests check_745aa61d92a0_30 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019f01e0f77e6cf6
原文节选
第二条（节选）　法律、法规对政务服务另有规定的，从其规定。
另有规定转致核对
-/
def check_52a04dfa5f88_2 : Rule := ⟨"", "法律、法规对政务服务", "另有规定", .alternative⟩
theorem rule_52a04dfa5f88_2 (e : Evidence) :
    review check_52a04dfa5f88_2 e = .refer ↔ directs check_52a04dfa5f88_2 e :=
  refer_iff check_52a04dfa5f88_2 e
example : tests check_52a04dfa5f88_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第三十五条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7d08e748f54f_35 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7d08e748f54f_35 (e : Evidence) :
    review check_7d08e748f54f_35 e = .refer ↔ directs check_7d08e748f54f_35 e :=
  refer_iff check_7d08e748f54f_35 e
example : tests check_7d08e748f54f_35 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市石刻保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824f4e2674c
原文节选
第三十七条（节选）　违反本条例规定的行为，法律法规已有处罚规定的，从其规定。
处罚转致核对
-/
def check_3054a57c1cae_37 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有处罚规定", .penalty⟩
theorem rule_3054a57c1cae_37 (e : Evidence) :
    review check_3054a57c1cae_37 e = .refer ↔ directs check_3054a57c1cae_37 e :=
  refer_iff check_3054a57c1cae_37 e
example : tests check_3054a57c1cae_37 =
    [.pending, .refer, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市禁止乱挖滥采砂石土矿产资源规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c474528a762a3
原文节选
第二条（节选）　法律、法规对砂石土矿产资源管理另有规定的，从其规定。
另有规定转致核对
-/
def check_0e38b0e07293_2 : Rule := ⟨"", "法律、法规对砂石土矿产资源管理", "另有规定", .alternative⟩
theorem rule_0e38b0e07293_2 (e : Evidence) :
    review check_0e38b0e07293_2 e = .refer ↔ directs check_0e38b0e07293_2 e :=
  refer_iff check_0e38b0e07293_2 e
example : tests check_0e38b0e07293_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第二条（节选）　法律、法规对红色资源保护传承、英雄烈士保护、文物保护、纪念设施保护、历史文化街区保护、历史建筑保护以及档案管理等另有规定的，从其规定。
另有规定转致核对
-/
def check_dc4a1faa0598_2 : Rule := ⟨"", "法律、法规对红色资源保护传承、英雄烈士保护、文物保护、纪念设施保护、历史文化街区保护、历史建筑保护以及档案管理等", "另有规定", .alternative⟩
theorem rule_dc4a1faa0598_2 (e : Evidence) :
    review check_dc4a1faa0598_2 e = .refer ↔ directs check_dc4a1faa0598_2 e :=
  refer_iff check_dc4a1faa0598_2 e
example : tests check_dc4a1faa0598_2 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172cc47e2540d05
原文节选
第二十二条（节选）　违反本条例规定的行为，法律法规已有法律责任规定的，从其规定。
责任转致核对
-/
def check_7dd1fb7a5705_22 : Rule := ⟨"违反本条例规定的行为，", "法律法规", "已有法律责任规定", .liability⟩
theorem rule_7dd1fb7a5705_22 (e : Evidence) :
    review check_7dd1fb7a5705_22 e = .refer ↔ directs check_7dd1fb7a5705_22 e :=
  refer_iff check_7dd1fb7a5705_22 e
example : tests check_7dd1fb7a5705_22 =
    [.refer, .pending, .pending, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《桂林市青狮潭水库饮用水水源保护管理规定》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863ab490ce55d7
原文节选
第十七条（节选）　法律法规对饮用水水源保护已有规定的，从其规定。
已有规定转致核对
-/
def check_d6a1c16629ae_17 : Rule := ⟨"", "法律法规对饮用水水源保护", "已有规定", .existing⟩
theorem rule_d6a1c16629ae_17 (e : Evidence) :
    review check_d6a1c16629ae_17 e = .refer ↔ directs check_d6a1c16629ae_17 e :=
  refer_iff check_d6a1c16629ae_17 e
example : tests check_d6a1c16629ae_17 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
