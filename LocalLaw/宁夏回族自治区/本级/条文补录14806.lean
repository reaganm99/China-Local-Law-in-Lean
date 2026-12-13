import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宁夏回族自治区产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b89227af5
原文节选
第十六条（节选）　违法产品的生产者、销售者被查处时下落不明的，产品质量监督管理部门可以发布公告，
同一记录可选事项核对
-/
def check_1b117e7da3da_16 : Rule :=
  ⟨"违法产品的生产者、销售者被查处时下落不明的，产品质量监督管理部门可以", true, .actIssue, "公告"⟩
theorem rule_1b117e7da3da_16 (e : Evidence) :
    review check_1b117e7da3da_16 e = .matched ↔ backed check_1b117e7da3da_16 e :=
  matched_iff check_1b117e7da3da_16 e
example : tests check_1b117e7da3da_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《宁夏回族自治区市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a024214e83641
原文节选
第三十九条（节选）　市容环境卫生行政主管部门依法实施罚款，应当遵守罚款决定与罚款收缴分离规定；
同一记录办理事项核对
-/
def check_788d88d6087e_39 : Rule :=
  ⟨"市容环境卫生行政主管部门依法实施罚款，应当", false, .actObserve, "罚款决定与罚款收缴分离规定"⟩
theorem rule_788d88d6087e_39 (e : Evidence) :
    review check_788d88d6087e_39 e = .matched ↔ backed check_788d88d6087e_39 e :=
  matched_iff check_788d88d6087e_39 e
example : tests check_788d88d6087e_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第五条（节选）　居民委员会、村民委员会、其他组织和社会志愿者受政府委托从事预防未成年人犯罪工作，政府及其有关部门应当提供资助和支持。
同一记录办理事项核对
-/
def check_73080d1649fa_5 : Rule :=
  ⟨"居民委员会、村民委员会、其他组织和社会志愿者受政府委托从事预防未成年人犯罪工作，政府及其有关部门应当", false, .actSupply, "资助和支持"⟩
theorem rule_73080d1649fa_5 (e : Evidence) :
    review check_73080d1649fa_5 e = .matched ↔ backed check_73080d1649fa_5 e :=
  matched_iff check_73080d1649fa_5 e
example : tests check_73080d1649fa_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
