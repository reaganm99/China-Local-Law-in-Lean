import LocalLaw.CrossReferences

/- 只核对地方条款“从其规定”所指向的条件，依次保留事项前文、依据及其限定、完整触发词组和类别。
未另列前文时仍须结合全文核对范围。适用版本、同一事项和是否确有特定规定分别取证。
未确认转致条件，不能推断无需负责或必然改用本条的其他措施。未给出任何外部规范的内容。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CrossReferences

/- 《哈尔滨市东北抗联文化保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d2257915c1b48
原文节选
第二十六条（节选）　本市在新民主主义革命、社会主义革命和建设等时期形成的，其他具有历史价值、纪念意义、教育意义的物质文化和精神文化的保护传承工作，法律法规有规定的，从其规定；
已有规定转致核对
-/
def check_99afa30fb275_26 : Rule := ⟨"本市在新民主主义革命、社会主义革命和建设等时期形成的，其他具有历史价值、纪念意义、教育意义的物质文化和精神文化的保护传承工作，", "法律法规", "有规定", .existing⟩
theorem rule_99afa30fb275_26 (e : Evidence) :
    review check_99afa30fb275_26 e = .refer ↔ directs check_99afa30fb275_26 e :=
  refer_iff check_99afa30fb275_26 e
example : tests check_99afa30fb275_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762662951f4823
原文节选
第三十六条（节选）　法律、法规对人工影响天气管理有规定的，从其规定。
已有规定转致核对
-/
def check_b2d3751c88c0_36 : Rule := ⟨"", "法律、法规对人工影响天气管理", "有规定", .existing⟩
theorem rule_b2d3751c88c0_36 (e : Evidence) :
    review check_b2d3751c88c0_36 e = .refer ↔ directs check_b2d3751c88c0_36 e :=
  refer_iff check_b2d3751c88c0_36 e
example : tests check_b2d3751c88c0_36 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a3398db025e3
原文节选
第三条（节选）　法律对设区的市人民代表大会及其常务委员会制定地方性法规的事项另有规定的，从其规定。
另有规定转致核对
-/
def check_bfd4409ecff7_3 : Rule := ⟨"", "法律对设区的市人民代表大会及其常务委员会制定地方性法规的事项", "另有规定", .alternative⟩
theorem rule_bfd4409ecff7_3 (e : Evidence) :
    review check_bfd4409ecff7_3 e = .refer ↔ directs check_bfd4409ecff7_3 e :=
  refer_iff check_bfd4409ecff7_3 e
example : tests check_bfd4409ecff7_3 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市农村环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894950beeb2296
原文节选
第二十六条（节选）　法律法规对农村环境卫生有规定的，从其规定。
已有规定转致核对
-/
def check_88a5f9195744_26 : Rule := ⟨"", "法律法规对农村环境卫生", "有规定", .existing⟩
theorem rule_88a5f9195744_26 (e : Evidence) :
    review check_88a5f9195744_26 e = .refer ↔ directs check_88a5f9195744_26 e :=
  refer_iff check_88a5f9195744_26 e
example : tests check_88a5f9195744_26 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173706b1cb005a2
原文节选
第七十条（节选）　法律、法规对历史文化名城的保护和监督管理有规定的，从其规定。
已有规定转致核对
-/
def check_826390397154_70 : Rule := ⟨"", "法律、法规对历史文化名城的保护和监督管理", "有规定", .existing⟩
theorem rule_826390397154_70 (e : Evidence) :
    review check_826390397154_70 e = .refer ↔ directs check_826390397154_70 e :=
  refer_iff check_826390397154_70 e
example : tests check_826390397154_70 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城乡容貌和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b5eef1c4d05
原文节选
第八十条（节选）　法律、法规对城乡容貌和环境卫生管理有规定的，从其规定。
已有规定转致核对
-/
def check_3dc8d3147aba_80 : Rule := ⟨"", "法律、法规对城乡容貌和环境卫生管理", "有规定", .existing⟩
theorem rule_3dc8d3147aba_80 (e : Evidence) :
    review check_3dc8d3147aba_80 e = .refer ↔ directs check_3dc8d3147aba_80 e :=
  refer_iff check_3dc8d3147aba_80 e
example : tests check_3dc8d3147aba_80 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b72917b4df5
原文节选
第五十九条（节选）　法律、法规对城市供水有规定的，从其规定。
已有规定转致核对
-/
def check_5631913bfe46_59 : Rule := ⟨"", "法律、法规对城市供水", "有规定", .existing⟩
theorem rule_5631913bfe46_59 (e : Evidence) :
    review check_5631913bfe46_59 e = .refer ↔ directs check_5631913bfe46_59 e :=
  refer_iff check_5631913bfe46_59 e
example : tests check_5631913bfe46_59 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市公共汽车电车轮渡船客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762683bad05535
原文节选
第六十八条（节选）　法律、法规对城市公共汽车、电车和轮渡船客运管理有规定的，从其规定。
已有规定转致核对
-/
def check_b5fb1aad4ce3_68 : Rule := ⟨"", "法律、法规对城市公共汽车、电车和轮渡船客运管理", "有规定", .existing⟩
theorem rule_b5fb1aad4ce3_68 (e : Evidence) :
    review check_b5fb1aad4ce3_68 e = .refer ↔ directs check_b5fb1aad4ce3_68 e :=
  refer_iff check_b5fb1aad4ce3_68 e
example : tests check_b5fb1aad4ce3_68 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6b4aa34d8a
原文节选
第三十九条（节选）　法律、法规对城市排水与污水处理有规定的，从其规定。
已有规定转致核对
-/
def check_36aa82c3d685_39 : Rule := ⟨"", "法律、法规对城市排水与污水处理", "有规定", .existing⟩
theorem rule_36aa82c3d685_39 (e : Evidence) :
    review check_36aa82c3d685_39 e = .refer ↔ directs check_36aa82c3d685_39 e :=
  refer_iff check_36aa82c3d685_39 e
example : tests check_36aa82c3d685_39 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b6693714d62
原文节选
第六十二条（节选）　法律、法规对城市绿化管理有规定的，从其规定。
已有规定转致核对
-/
def check_89070957948b_62 : Rule := ⟨"", "法律、法规对城市绿化管理", "有规定", .existing⟩
theorem rule_89070957948b_62 (e : Evidence) :
    review check_89070957948b_62 e = .refer ↔ directs check_89070957948b_62 e :=
  refer_iff check_89070957948b_62 e
example : tests check_89070957948b_62 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50189494c9758731e
原文节选
第五十五条（节选）　法律、法规对城市轨道交通管理有规定的，从其规定。
已有规定转致核对
-/
def check_8bb90a4ad258_55 : Rule := ⟨"", "法律、法规对城市轨道交通管理", "有规定", .existing⟩
theorem rule_8bb90a4ad258_55 (e : Evidence) :
    review check_8bb90a4ad258_55 e = .refer ↔ directs check_8bb90a4ad258_55 e :=
  refer_iff check_8bb90a4ad258_55 e
example : tests check_8bb90a4ad258_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401762b3f4b224c81
原文节选
第六十八条（节选）　法律、法规对城市道路管理有规定的，从其规定。
已有规定转致核对
-/
def check_764f5b15458f_68 : Rule := ⟨"", "法律、法规对城市道路管理", "有规定", .existing⟩
theorem rule_764f5b15458f_68 (e : Evidence) :
    review check_764f5b15458f_68 e = .refer ↔ directs check_764f5b15458f_68 e :=
  refer_iff check_764f5b15458f_68 e
example : tests check_764f5b15458f_68 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市学校食品安全管理规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be000ad663148
原文节选
第二十六条（节选）　法律、法规对食品安全管理另有规定的，从其规定。
另有规定转致核对
-/
def check_1d5d10721ebf_26 : Rule := ⟨"", "法律、法规对食品安全管理", "另有规定", .alternative⟩
theorem rule_1d5d10721ebf_26 (e : Evidence) :
    review check_1d5d10721ebf_26 e = .refer ↔ directs check_1d5d10721ebf_26 e :=
  refer_iff check_1d5d10721ebf_26 e
example : tests check_1d5d10721ebf_26 =
    [.pending, .pending, .refer, .pending, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193666df2401b1f
原文节选
第五十五条（节选）　法律、法规对客运出租汽车管理有规定的，从其规定。
已有规定转致核对
-/
def check_cde91cab2cd8_55 : Rule := ⟨"", "法律、法规对客运出租汽车管理", "有规定", .existing⟩
theorem rule_cde91cab2cd8_55 (e : Evidence) :
    review check_cde91cab2cd8_55 e = .refer ↔ directs check_cde91cab2cd8_55 e :=
  refer_iff check_cde91cab2cd8_55 e
example : tests check_cde91cab2cd8_55 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市居家养老服务设施条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf09190d01aa4
原文节选
第二十三条（节选）　法律法规对居家养老服务设施相关工作有规定的，从其规定。
已有规定转致核对
-/
def check_4e8c88a4fc02_23 : Rule := ⟨"", "法律法规对居家养老服务设施相关工", "作有规定", .existing⟩
theorem rule_4e8c88a4fc02_23 (e : Evidence) :
    review check_4e8c88a4fc02_23 e = .refer ↔ directs check_4e8c88a4fc02_23 e :=
  refer_iff check_4e8c88a4fc02_23 e
example : tests check_4e8c88a4fc02_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市应用散装水泥和预拌混凝土管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176266df2bc54a1
原文节选
第二十七条（节选）　法律、法规对应用散装水泥和预拌混凝土管理有规定的，从其规定。
已有规定转致核对
-/
def check_09fb2516b39b_27 : Rule := ⟨"", "法律、法规对应用散装水泥和预拌混凝土管理", "有规定", .existing⟩
theorem rule_09fb2516b39b_27 (e : Evidence) :
    review check_09fb2516b39b_27 e = .refer ↔ directs check_09fb2516b39b_27 e :=
  refer_iff check_09fb2516b39b_27 e
example : tests check_09fb2516b39b_27 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市房地产经纪管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017df9656e0b3041
原文节选
第四十八条（节选）　法律、法规对房地产经纪管理有规定的，从其规定。
已有规定转致核对
-/
def check_149080b38a14_48 : Rule := ⟨"", "法律、法规对房地产经纪管理", "有规定", .existing⟩
theorem rule_149080b38a14_48 (e : Evidence) :
    review check_149080b38a14_48 e = .refer ↔ directs check_149080b38a14_48 e :=
  refer_iff check_149080b38a14_48 e
example : tests check_149080b38a14_48 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市改造后老旧住宅小区物业管理规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a66b7115619
原文节选
第十八条（节选）　法律、法规对改造后老旧住宅小区物业管理有规定的，从其规定。
已有规定转致核对
-/
def check_335e4d9a679b_18 : Rule := ⟨"", "法律、法规对改造后老旧住宅小区物业管理", "有规定", .existing⟩
theorem rule_335e4d9a679b_18 (e : Evidence) :
    review check_335e4d9a679b_18 e = .refer ↔ directs check_335e4d9a679b_18 e :=
  refer_iff check_335e4d9a679b_18 e
example : tests check_335e4d9a679b_18 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江新发饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a6cdd625684
原文节选
第三十四条（节选）　法律法规对饮用水水源保护有规定的，从其规定。
已有规定转致核对
-/
def check_56d712278cb2_34 : Rule := ⟨"", "法律法规对饮用水水源保护", "有规定", .existing⟩
theorem rule_56d712278cb2_34 (e : Evidence) :
    review check_56d712278cb2_34 e = .refer ↔ directs check_56d712278cb2_34 e :=
  refer_iff check_56d712278cb2_34 e
example : tests check_56d712278cb2_34 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市松花江沿江旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019366728ee21b50
原文节选
第四十二条（节选）　法律法规对沿江旅游发展有规定的，从其规定。
已有规定转致核对
-/
def check_f97717d27600_42 : Rule := ⟨"", "法律法规对沿江旅游发展", "有规定", .existing⟩
theorem rule_f97717d27600_42 (e : Evidence) :
    review check_f97717d27600_42 e = .refer ↔ directs check_f97717d27600_42 e :=
  refer_iff check_f97717d27600_42 e
example : tests check_f97717d27600_42 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市校车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a6130180f3e306e92803
原文节选
第二十三条（节选）　法律、法规对校车安全管理有规定的，从其规定。
已有规定转致核对
-/
def check_ed2472ebe6fb_23 : Rule := ⟨"", "法律、法规对校车安全管理", "有规定", .existing⟩
theorem rule_ed2472ebe6fb_23 (e : Evidence) :
    review check_ed2472ebe6fb_23 e = .refer ↔ directs check_ed2472ebe6fb_23 e :=
  refer_iff check_ed2472ebe6fb_23 e
example : tests check_ed2472ebe6fb_23 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市水生态监测条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b49bbb158d3
原文节选
第三十三条（节选）　法律、法规对水生态监测有规定的，从其规定。
已有规定转致核对
-/
def check_06f057ae29d9_33 : Rule := ⟨"", "法律、法规对水生态监测", "有规定", .existing⟩
theorem rule_06f057ae29d9_33 (e : Evidence) :
    review check_06f057ae29d9_33 e = .refer ↔ directs check_06f057ae29d9_33 e :=
  refer_iff check_06f057ae29d9_33 e
example : tests check_06f057ae29d9_33 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f1321a34e4
原文节选
第四十六条（节选）　法律、法规对爱国卫生工作有规定的，从其规定。
已有规定转致核对
-/
def check_1f3345a79058_46 : Rule := ⟨"", "法律、法规对爱国卫生工", "作有规定", .existing⟩
theorem rule_1f3345a79058_46 (e : Evidence) :
    review check_1f3345a79058_46 e = .refer ↔ directs check_1f3345a79058_46 e :=
  refer_iff check_1f3345a79058_46 e
example : tests check_1f3345a79058_46 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183d3f313d45bde
原文节选
第三十二条（节选）　法律、法规对生活垃圾分类管理有规定的，从其规定。
已有规定转致核对
-/
def check_c24cfc0948b1_32 : Rule := ⟨"", "法律、法规对生活垃圾分类管理", "有规定", .existing⟩
theorem rule_c24cfc0948b1_32 (e : Evidence) :
    review check_c24cfc0948b1_32 e = .refer ↔ directs check_c24cfc0948b1_32 e :=
  refer_iff check_c24cfc0948b1_32 e
example : tests check_c24cfc0948b1_32 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762b71dde759ab
原文节选
第五十九条（节选）　法律、法规对电梯安全管理有规定的，从其规定。
已有规定转致核对
-/
def check_7772e4cc1411_59 : Rule := ⟨"", "法律、法规对电梯安全管理", "有规定", .existing⟩
theorem rule_7772e4cc1411_59 (e : Evidence) :
    review check_7772e4cc1411_59 e = .refer ↔ directs check_7772e4cc1411_59 e :=
  refer_iff check_7772e4cc1411_59 e
example : tests check_7772e4cc1411_59 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市社会信用体系建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370177050a262b1c64
原文节选
第四十四条（节选）　法律、法规对社会信用体系建设有规定的，从其规定。
已有规定转致核对
-/
def check_94544702489d_44 : Rule := ⟨"", "法律、法规对社会信用体系建设", "有规定", .existing⟩
theorem rule_94544702489d_44 (e : Evidence) :
    review check_94544702489d_44 e = .refer ↔ directs check_94544702489d_44 e :=
  refer_iff check_94544702489d_44 e
example : tests check_94544702489d_44 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市违法建设防控和查处条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977f78ee3350f
原文节选
第二十九条（节选）　法律、法规对违法建设防控和查处有规定的，从其规定。
已有规定转致核对
-/
def check_348b32b5451e_29 : Rule := ⟨"", "法律、法规对违法建设防控和查处", "有规定", .existing⟩
theorem rule_348b32b5451e_29 (e : Evidence) :
    review check_348b32b5451e_29 e = .refer ↔ directs check_348b32b5451e_29 e :=
  refer_iff check_348b32b5451e_29 e
example : tests check_348b32b5451e_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市金上京遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017977fe569f3531
原文节选
第二十九条（节选）　有关法律、法规对遗址保护有规定的，从其规定。
已有规定转致核对
-/
def check_0413cc6581f6_29 : Rule := ⟨"", "有关法律、法规对遗址保护", "有规定", .existing⟩
theorem rule_0413cc6581f6_29 (e : Evidence) :
    review check_0413cc6581f6_29 e = .refer ↔ directs check_0413cc6581f6_29 e :=
  refer_iff check_0413cc6581f6_29 e
example : tests check_0413cc6581f6_29 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

/- 《哈尔滨市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019467b121a06a2c
原文节选
第二十五条（节选）　法律、法规对雷电灾害防御有规定的，从其规定。
已有规定转致核对
-/
def check_3f0691cf53a6_25 : Rule := ⟨"", "法律、法规对雷电灾害防御", "有规定", .existing⟩
theorem rule_3f0691cf53a6_25 (e : Evidence) :
    review check_3f0691cf53a6_25 e = .refer ↔ directs check_3f0691cf53a6_25 e :=
  refer_iff check_3f0691cf53a6_25 e
example : tests check_3f0691cf53a6_25 =
    [.pending, .pending, .pending, .refer, .outside, .otherSource, .otherMatter, .conditionAbsent,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
