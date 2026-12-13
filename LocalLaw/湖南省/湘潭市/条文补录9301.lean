import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《湘潭市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016859cd0bc20f07
原文节选
第五条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）市行政区域内特别重大事项。
按项核对地方立法事项
-/
def check_465b776b4f52_5 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "市行政区域内特别重大事项"]⟩
theorem rule_465b776b4f52_5 (i : Nat) (e : Evidence) :
    review check_465b776b4f52_5 i e = positive check_465b776b4f52_5.mode ↔
    e.scope check_465b776b4f52_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_465b776b4f52_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_465b776b4f52_5 i e
example : tests check_465b776b4f52_5 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第十二条（节选）　符合下列条件之一的建(构)筑物，可以认定为历史建筑：(一)建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的;(二)反映湘潭历史文化和民俗传统，具有时代特征和地域特色的;(三)作坊、商铺、厂房、仓库、码头和桥梁等在湘潭经济社会发展史上具有一定代表性或者典型性的;(四)与重大历史事件或者著名人物有关的;(五)其他具有历史、科学、艺术、社会价值，或者纪念、教育意义的。
按项核对择一事由
-/
def check_082a4fa46c50_12 : Rule :=
  ⟨"符合下列条件之一的建(构)筑物，可以认定为历史建筑：", .trigger, ["建筑样式、结构、材料、施工工艺或者工程技术具有建筑艺术特色或者科学研究价值的", "反映湘潭历史文化和民俗传统，具有时代特征和地域特色的", "作坊、商铺、厂房、仓库、码头和桥梁等在湘潭经济社会发展史上具有一定代表性或者典型性的", "与重大历史事件或者著名人物有关的", "其他具有历史、科学、艺术、社会价值，或者纪念、教育意义的"]⟩
theorem rule_082a4fa46c50_12 (i : Nat) (e : Evidence) :
    review check_082a4fa46c50_12 i e = positive check_082a4fa46c50_12.mode ↔
    e.scope check_082a4fa46c50_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_082a4fa46c50_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_082a4fa46c50_12 i e
example : tests check_082a4fa46c50_12 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第二十六条（节选）　历史文化街区保护规划应当包括下列内容：(一)评估历史文化价值、特点和存在问题;(二)确定保护原则和保护内容;(三)确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施;(四)提出保护范围内建(构)筑物和环境要素的分类保护整治要求，对历史建筑进行编号，分别提出保护利用的内容和要求;(五)提出挖掘历史文化内涵、延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施;(六)提出改善交通等基础设施、公共服务设施、居住环境的规划方案;(七)提出规划实施保障措施。
按项核对办理要求
-/
def check_082a4fa46c50_26 : Rule :=
  ⟨"历史文化街区保护规划应当包括下列内容：", .duty, ["评估历史文化价值、特点和存在问题", "确定保护原则和保护内容", "确定保护范围，包括核心保护范围和建设控制地带界线，制定相应的保护控制措施", "提出保护范围内建(构)筑物和环境要素的分类保护整治要求，对历史建筑进行编号，分别提出保护利用的内容和要求", "提出挖掘历史文化内涵、延续继承和弘扬传统文化、保护非物质文化遗产的内容和规划措施", "提出改善交通等基础设施、公共服务设施、居住环境的规划方案", "提出规划实施保障措施"]⟩
theorem rule_082a4fa46c50_26 (i : Nat) (e : Evidence) :
    review check_082a4fa46c50_26 i e = positive check_082a4fa46c50_26.mode ↔
    e.scope check_082a4fa46c50_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_082a4fa46c50_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_082a4fa46c50_26 i e
example : tests check_082a4fa46c50_26 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e33ae861b09c3
原文节选
第三十五条（节选）　历史建筑档案包括以下资料：(一)历史建筑的技术资料;(二)历史建筑现状使用情况;(三)历史建筑权属变化情况;(四)维护、修缮、装饰装修形成的资料;(五)有关历史沿革、历史事件、历史人物及历史文化内涵等资料;(六)迁移、拆除或者异地重建的测绘、信息记录和相关资料。
按项核对列明范围
-/
def check_082a4fa46c50_35 : Rule :=
  ⟨"历史建筑档案包括以下资料：", .includeItem, ["历史建筑的技术资料", "历史建筑现状使用情况", "历史建筑权属变化情况", "维护、修缮、装饰装修形成的资料", "有关历史沿革、历史事件、历史人物及历史文化内涵等资料", "迁移、拆除或者异地重建的测绘、信息记录和相关资料"]⟩
theorem rule_082a4fa46c50_35 (i : Nat) (e : Evidence) :
    review check_082a4fa46c50_35 i e = positive check_082a4fa46c50_35.mode ↔
    e.scope check_082a4fa46c50_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_082a4fa46c50_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_082a4fa46c50_35 i e
example : tests check_082a4fa46c50_35 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第十一条（节选）　有下列情形之一的，确需改变永久保护绿地使用性质的，市、县（市）城市绿化行政主管部门应当会同自然资源和规划行政主管部门将改变方案向社会公布、征求意见、举行听证会，并按照确定程序，报相应机关批准和备案：（一）国土空间总体规划调整；(二)因国家和省重大公用设施建设的需要;(三)其他法定情形。
按项核对择一事由
-/
def check_5ac078019551_11 : Rule :=
  ⟨"有下列情形之一的，确需改变永久保护绿地使用性质的，市、县（市）城市绿化行政主管部门应当会同自然资源和规划行政主管部门将改变方案向社会公布、征求意见、举行听证会，并按照确定程序，报相应机关批准和备案：", .trigger, ["国土空间总体规划调整", "因国家和省重大公用设施建设的需要", "其他法定情形"]⟩
theorem rule_5ac078019551_11 (i : Nat) (e : Evidence) :
    review check_5ac078019551_11 i e = positive check_5ac078019551_11.mode ↔
    e.scope check_5ac078019551_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ac078019551_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ac078019551_11 i e
example : tests check_5ac078019551_11 =
    [.badIndex, .badIndex, .reasonMatch, .reasonMatch, .notMatched, .notMatched, .reasonMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第二十四条（节选）　城市绿化养护管理的责任人应当履行下列职责：(一)按照绿化养护技术规范和标准进行养护;(二)定期检查，及时修护、补种或者更换受损、死亡的花草树木和地被植物;(三)维持绿化养护管理范围内绿地率指标;(四)对损坏绿化及其设施的行为及时劝阻并报告城市绿化行政主管部门;(五)法律、法规、规章规定的其他绿化职责。
按项核对明列职责
-/
def check_5ac078019551_24 : Rule :=
  ⟨"城市绿化养护管理的责任人应当履行下列职责：", .role, ["按照绿化养护技术规范和标准进行养护", "定期检查，及时修护、补种或者更换受损、死亡的花草树木和地被植物", "维持绿化养护管理范围内绿地率指标", "对损坏绿化及其设施的行为及时劝阻并报告城市绿化行政主管部门", "法律、法规、规章规定的其他绿化职责"]⟩
theorem rule_5ac078019551_24 (i : Nat) (e : Evidence) :
    review check_5ac078019551_24 i e = positive check_5ac078019551_24.mode ↔
    e.scope check_5ac078019551_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ac078019551_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ac078019551_24 i e
example : tests check_5ac078019551_24 =
    [.badIndex, .badIndex, .roleMatch, .roleMatch, .notMatched, .notMatched, .roleMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《湘潭市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33a48b3405d9
原文节选
第三十二条（节选）　禁止下列损坏城市绿化和绿化设施的行为:(一)损坏树木花草，践踏绿篱和草坪;(二)利用树木、绿化设施作为支撑物或者固定物;(三)在公园绿地等非指定区域轮滑、烧烤等;(四)损坏城市亭、台、廊、榭、置石等城市绿化设施;(五)在城市绿地上擅自挖坑、采石、取土、焚烧;(六)在城市绿地上停放车辆，堆放杂物，倾倒垃圾，排放污水、污物;(七)在城市绿地内放养禽畜、打猎、种植蔬菜或者其他农作物;(八)其他破坏城市绿化及其设施的行为。
按项核对明列禁止
-/
def check_5ac078019551_32 : Rule :=
  ⟨"禁止下列损坏城市绿化和绿化设施的行为:", .ban, ["损坏树木花草，践踏绿篱和草坪", "利用树木、绿化设施作为支撑物或者固定物", "在公园绿地等非指定区域轮滑、烧烤等", "损坏城市亭、台、廊、榭、置石等城市绿化设施", "在城市绿地上擅自挖坑、采石、取土、焚烧", "在城市绿地上停放车辆，堆放杂物，倾倒垃圾，排放污水、污物", "在城市绿地内放养禽畜、打猎、种植蔬菜或者其他农作物", "其他破坏城市绿化及其设施的行为"]⟩
theorem rule_5ac078019551_32 (i : Nat) (e : Evidence) :
    review check_5ac078019551_32 i e = positive check_5ac078019551_32.mode ↔
    e.scope check_5ac078019551_32.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_5ac078019551_32 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_5ac078019551_32 i e
example : tests check_5ac078019551_32 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
