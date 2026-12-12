import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《宣城市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b554aad692151
原文节选
第十二条（节选）　业主在物业管理活动中履行以下义务：（一）遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定；（二）遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度；（三）按照国家有关规定交纳物业专项维修资金；（四）按照物业服务合同约定交纳物业服务费用；（五）配合、支持物业服务企业按照管理规约、物业服务合同实施的物业管理活动；（六）法律、法规规定的其他义务。
清单义务适用
-/
def check_dab41733de86_12 : Rule := ⟨.duty, "业主在物业管理活动中履行以下义务：", ["遵守管理规约、业主大会议事规则，执行业主大会的决定和业主大会授权业主委员会作出的决定", "遵守物业管理区域内物业共用部位和共用设施设备的使用、公共秩序和环境卫生的维护等方面的规章制度", "按照国家有关规定交纳物业专项维修资金", "按照物业服务合同约定交纳物业服务费用", "配合、支持物业服务企业按照管理规约、物业服务合同实施的物业管理活动", "法律、法规规定的其他义务"]⟩
theorem rule_dab41733de86_12 (e : Evidence) (k : Nat) (s : String)
    (h : check_dab41733de86_12.items[k]? = some s) (a : eligible e s) :
    review check_dab41733de86_12 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_dab41733de86_12 e k s h a
example : tests check_dab41733de86_12 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宣城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a35315953e7
原文节选
第十一条（节选）　个人养犬应当符合下列条件：（一）具有完全民事行为能力；（二）具有固定住所；（三）法律、法规规定的其他条件。
清单义务适用
-/
def check_0785eb40962d_11 : Rule := ⟨.duty, "个人养犬应当符合下列条件：", ["具有完全民事行为能力", "具有固定住所", "法律、法规规定的其他条件"]⟩
theorem rule_0785eb40962d_11 (e : Evidence) (k : Nat) (s : String)
    (h : check_0785eb40962d_11.items[k]? = some s) (a : eligible e s) :
    review check_0785eb40962d_11 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_0785eb40962d_11 e k s h a
example : tests check_0785eb40962d_11 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宣城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018560dd979f3f61
原文节选
第二十五条（节选）　符合条件的居家养老服务机构依法享受下列优惠政策：（一）用水、用电、用气、用热价格按照居民生活类价格执行；（二）有线电视收视维护费、电话、宽带网络使用费用减半收取，有线电视、供电、供水建安价格和安装材料按成本价收取；（三）投保保险的保费补助；（四）一次性建设补助和日常运营补贴。
清单权利适用
-/
def check_045075261cb0_25 : Rule := ⟨.right, "符合条件的居家养老服务机构依法享受下列优惠政策：", ["用水、用电、用气、用热价格按照居民生活类价格执行", "有线电视收视维护费、电话、宽带网络使用费用减半收取，有线电视、供电、供水建安价格和安装材料按成本价收取", "投保保险的保费补助", "一次性建设补助和日常运营补贴"]⟩
theorem rule_045075261cb0_25 (e : Evidence) (k : Nat) (s : String)
    (h : check_045075261cb0_25.items[k]? = some s) (a : eligible e s) :
    review check_045075261cb0_25 e (k+1) = resolve .right (e.acted s) :=
  applicable check_045075261cb0_25 e k s h a
example : tests check_045075261cb0_25 =
    [.invalidIndex, .listedRight, .listedRight, .listedRight, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《宣纸保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01632382915e41b8
原文节选
第十五条（节选）　泾县人民政府文化主管部门在编制宣纸文化生态保护区专项保护规划时应当考虑下列因素：（一）传统文化积淀丰厚、存续状态良好；（二）具有较高的历史、文化价值和鲜明的区域特色；（三）所依存的自然生态环境和人文生态环境良好。
清单义务适用
-/
def check_408092141103_15 : Rule := ⟨.duty, "泾县人民政府文化主管部门在编制宣纸文化生态保护区专项保护规划时应当考虑下列因素：", ["传统文化积淀丰厚、存续状态良好", "具有较高的历史、文化价值和鲜明的区域特色", "所依存的自然生态环境和人文生态环境良好"]⟩
theorem rule_408092141103_15 (e : Evidence) (k : Nat) (s : String)
    (h : check_408092141103_15.items[k]? = some s) (a : eligible e s) :
    review check_408092141103_15 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_408092141103_15 e k s h a
example : tests check_408092141103_15 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
