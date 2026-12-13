import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十五条（节选）　各级人民代表大会代表的名额，依照选举法有关规定确定:\（一）省人民代表大会代表的名额，由全国人民代表大会常务委员会确定；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_de57a38d7235_15 : Rule :=
  ⟨"各级人民代表大会代表的名额，依照选举法有关规定确定:", .includeItem, ["省人民代表大会代表的名额，由全国人民代表大会常务委员会确定；"]⟩
theorem rule_de57a38d7235_15 (e : Evidence) :
    review check_de57a38d7235_15 1 e = positive check_de57a38d7235_15.mode ↔
    e.scope check_de57a38d7235_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de57a38d7235_15 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_de57a38d7235_15 1 e
set_option maxRecDepth 4096 in
example : tests check_de57a38d7235_15 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_de57a38d7235_15 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二十五条（节选）　下列人员的选民登记按照国家法律有关规定执行:\（一）被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_de57a38d7235_25 : Rule :=
  ⟨"下列人员的选民登记按照国家法律有关规定执行:", .includeItem, ["被判处有期徒刑、拘役、管制而没有附加剥夺政治权利的；"]⟩
theorem rule_de57a38d7235_25 (e : Evidence) :
    review check_de57a38d7235_25 1 e = positive check_de57a38d7235_25.mode ↔
    e.scope check_de57a38d7235_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_de57a38d7235_25 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_de57a38d7235_25 1 e
set_option maxRecDepth 4096 in
example : tests check_de57a38d7235_25 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_de57a38d7235_25 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第二十三条（节选）　教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：\（一）品行不良，侮辱、打骂、体罚或者变相体罚学生，情节严重或者经教育不改的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_af53c6979373_23 : Rule :=
  ⟨"教师有下列情形之一的，由所在学校、其他教育机构或者教育行政部门给予行政处分或者解聘：", .includeItem, ["品行不良，侮辱、打骂、体罚或者变相体罚学生，情节严重或者经教育不改的；"]⟩
theorem rule_af53c6979373_23 (e : Evidence) :
    review check_af53c6979373_23 1 e = positive check_af53c6979373_23.mode ↔
    e.scope check_af53c6979373_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_af53c6979373_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_af53c6979373_23 1 e
set_option maxRecDepth 4096 in
example : tests check_af53c6979373_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_af53c6979373_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016532bababa0184
原文节选
第八十一条（节选）　本办法中下列用语的含义是：\（一）工疗、农疗机构，是指集劳动和康复为一体的，组织精神、智力等残疾人员参加适当生产劳动、实施康复治疗与训练、开展生活与职业技能训练的集中安置残疾人机构，包括精神病院附设的工疗康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者农疗站等。
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_effc2d126e0f_81 : Rule :=
  ⟨"本办法中下列用语的含义是：", .includeItem, ["工疗、农疗机构，是指集劳动和康复为一体的，组织精神、智力等残疾人员参加适当生产劳动、实施康复治疗与训练、开展生活与职业技能训练的集中安置残疾人机构，包括精神病院附设的工疗康复车间、企业附设的工疗车间、基层政府和组织兴办的工疗或者农疗站等。"]⟩
theorem rule_effc2d126e0f_81 (e : Evidence) :
    review check_effc2d126e0f_81 1 e = positive check_effc2d126e0f_81.mode ↔
    e.scope check_effc2d126e0f_81.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_effc2d126e0f_81 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_effc2d126e0f_81 1 e
set_option maxRecDepth 4096 in
example : tests check_effc2d126e0f_81 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_effc2d126e0f_81 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二十三条（节选）　对违反本办法有关条款的行政处罚权限：\（一）部、省属矿山企业、外商投资矿山企业以及部队驻粤单位和省属企、事业单位开办的矿山企业违反本办法的，由省安监部门进行处罚；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_0450a1482a92_23 : Rule :=
  ⟨"对违反本办法有关条款的行政处罚权限：", .includeItem, ["部、省属矿山企业、外商投资矿山企业以及部队驻粤单位和省属企、事业单位开办的矿山企业违反本办法的，由省安监部门进行处罚；"]⟩
theorem rule_0450a1482a92_23 (e : Evidence) :
    review check_0450a1482a92_23 1 e = positive check_0450a1482a92_23.mode ↔
    e.scope check_0450a1482a92_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0450a1482a92_23 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_0450a1482a92_23 1 e
set_option maxRecDepth 4096 in
example : tests check_0450a1482a92_23 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_0450a1482a92_23 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省水产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bd27202430
原文节选
第三十四条（节选）　县级以上人民政府农业农村行政主管部门、市场监督管理部门、渔政监督管理机构依职权实施水产品质量安全监督检查，可以采取下列措施：\（一）进入生产经营场所实施现场检查；
列举首项与共同条件之按项核对可选方式
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_60ca16bfb4cf_34 : Rule :=
  ⟨"县级以上人民政府农业农村行政主管部门、市场监督管理部门、渔政监督管理机构依职权实施水产品质量安全监督检查，可以采取下列措施：", .option, ["进入生产经营场所实施现场检查；"]⟩
theorem rule_60ca16bfb4cf_34 (e : Evidence) :
    review check_60ca16bfb4cf_34 1 e = positive check_60ca16bfb4cf_34.mode ↔
    e.scope check_60ca16bfb4cf_34.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_60ca16bfb4cf_34 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_60ca16bfb4cf_34 1 e
set_option maxRecDepth 4096 in
example : tests check_60ca16bfb4cf_34 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_60ca16bfb4cf_34 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4bfdd5a245a
原文节选
第十四条（节选）　从事养殖生产的单位和个人应当遵守下列规定：\（一）使用全民所有的水域、滩涂从事养殖生产的，按照养殖证许可使用的范围进行生产；
列举首项与共同条件之按项核对办理要求
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_47305c5ca850_14 : Rule :=
  ⟨"从事养殖生产的单位和个人应当遵守下列规定：", .duty, ["使用全民所有的水域、滩涂从事养殖生产的，按照养殖证许可使用的范围进行生产；"]⟩
theorem rule_47305c5ca850_14 (e : Evidence) :
    review check_47305c5ca850_14 1 e = positive check_47305c5ca850_14.mode ↔
    e.scope check_47305c5ca850_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_47305c5ca850_14 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_47305c5ca850_14 1 e
set_option maxRecDepth 4096 in
example : tests check_47305c5ca850_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_47305c5ca850_14 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第五十条（节选）　从事特种设备活动的单位有下列情形之一的，责令限期改正，处五千元罚款：\（一）违反本条例第十一条规定，从事特种设备生产的单位，其法定代表人或者主要负责人变更未按规定备案，或者其单位名称、单位地址变更未按规定申请办理变更手续的；
列举首项与共同条件之按项核对列明范围
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_ecbb29321be5_50 : Rule :=
  ⟨"从事特种设备活动的单位有下列情形之一的，责令限期改正，处五千元罚款：", .includeItem, ["违反本条例第十一条规定，从事特种设备生产的单位，其法定代表人或者主要负责人变更未按规定备案，或者其单位名称、单位地址变更未按规定申请办理变更手续的；"]⟩
theorem rule_ecbb29321be5_50 (e : Evidence) :
    review check_ecbb29321be5_50 1 e = positive check_ecbb29321be5_50.mode ↔
    e.scope check_ecbb29321be5_50.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_ecbb29321be5_50 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_ecbb29321be5_50 1 e
set_option maxRecDepth 4096 in
example : tests check_ecbb29321be5_50 =
    [.badIndex, .badIndex, .included, .included, .included, .included, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_ecbb29321be5_50 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c502d04a772d
原文节选
第二十六条（节选）　任何单位和个人不得有下列危害社会信用信息安全的行为：（一）虚构、篡改、违规删除社会信用信息；
列举首项与共同条件之按项核对明列禁止
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_f33edbcd2fa9_26 : Rule :=
  ⟨"任何单位和个人不得有下列危害社会信用信息安全的行为：", .ban, ["虚构、篡改、违规删除社会信用信息；"]⟩
theorem rule_f33edbcd2fa9_26 (e : Evidence) :
    review check_f33edbcd2fa9_26 1 e = positive check_f33edbcd2fa9_26.mode ↔
    e.scope check_f33edbcd2fa9_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f33edbcd2fa9_26 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_f33edbcd2fa9_26 1 e
set_option maxRecDepth 4096 in
example : tests check_f33edbcd2fa9_26 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .banMatch, .banMatch, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_f33edbcd2fa9_26 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第四十条（节选）　鼓励下列节能及综合利用能源措施：\（一）推广余热、余气、沼气、余压、垃圾、生物质能、煤矸石、油母页岩等资源综合利用发电技术；
列举首项与共同条件之按项核对政策支持
-/
-- 仅判断序号一，序号二及以后不在本节选中。编号越界不表示该项不存在。
def check_50409fafc431_40 : Rule :=
  ⟨"鼓励下列节能及综合利用能源措施：", .support, ["推广余热、余气、沼气、余压、垃圾、生物质能、煤矸石、油母页岩等资源综合利用发电技术；"]⟩
theorem rule_50409fafc431_40 (e : Evidence) :
    review check_50409fafc431_40 1 e = positive check_50409fafc431_40.mode ↔
    e.scope check_50409fafc431_40.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_50409fafc431_40 1 = some s ∧ e.applies 1 s = .yes ∧ e.established 1 s = .yes :=
  positive_iff check_50409fafc431_40 1 e
set_option maxRecDepth 4096 in
example : tests check_50409fafc431_40 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl
example : review check_50409fafc431_40 1 ⟨fun _ => .yes, .yes, fun _ _ => .yes, fun _ _ => .no⟩ =
    .notMatched := by rfl

end LocalLaw.Supplement
