import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十九条（节选）　任何单位或者个人不得实施下列影响村容村貌的行为：（一）在公共场所随地吐痰、便溺；（二）随意倾倒、抛撒、堆放、焚烧废弃物；（三）擅自占用道路、广场等公共场所堆放物料；（四）私搭乱建、乱贴乱画、乱停乱放；（五）其他影响村容村貌的行为。
清单禁止适用
-/
def check_f82f8e034892_19 : Rule := ⟨.prohibition, "任何单位或者个人不得实施下列影响村容村貌的行为：", ["在公共场所随地吐痰、便溺", "随意倾倒、抛撒、堆放、焚烧废弃物", "擅自占用道路、广场等公共场所堆放物料", "私搭乱建、乱贴乱画、乱停乱放", "其他影响村容村貌的行为"]⟩
theorem rule_f82f8e034892_19 (e : Evidence) (k : Nat) (s : String)
    (h : check_f82f8e034892_19.items[k]? = some s) (a : eligible e s) :
    review check_f82f8e034892_19 e (k+1) = resolve .prohibition (e.acted s) :=
  applicable check_f82f8e034892_19 e k s h a
example : tests check_f82f8e034892_19 =
    [.invalidIndex, .prohibitedAct, .met, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第十一条（节选）　办理砂石料采矿许可证时，应当向市、县（区）自然资源主管部门提交下列资料：（一）依法设立矿山企业的批准文件；（二）砂石料采矿权登记申请书和矿区范围图；（三）采矿权申请人的资质条件证明；（四）砂石料矿产资源开发利用方案及评审意见；（五）砂石料矿山地质环境保护与土地复垦方案及评审意见；（六）环境影响评价文件及批复意见；（七）水土保持方案及批复意见；（八）法律、法规规定的其他资料。
清单义务适用
-/
def check_ad216f7c397d_11 : Rule := ⟨.duty, "办理砂石料采矿许可证时，应当向市、县（区）自然资源主管部门提交下列资料：", ["依法设立矿山企业的批准文件", "砂石料采矿权登记申请书和矿区范围图", "采矿权申请人的资质条件证明", "砂石料矿产资源开发利用方案及评审意见", "砂石料矿山地质环境保护与土地复垦方案及评审意见", "环境影响评价文件及批复意见", "水土保持方案及批复意见", "法律、法规规定的其他资料"]⟩
theorem rule_ad216f7c397d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_ad216f7c397d_11.items[k]? = some s) (a : eligible e s) :
    review check_ad216f7c397d_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_ad216f7c397d_11 e k s h a
example : tests check_ad216f7c397d_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
