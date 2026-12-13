import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《白山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bbe53af3a18
原文节选
第三十一条（节选）　责任人按下列规定确定：（一）村（居）民的宅基地、承包地和居住地，村（居）民或者使用人为责任人；（二）集市、农贸市场，管理者为责任人；（三）旅游、餐饮、娱乐、商店、公园、广场、公共绿地等公共场所，经营者或管理者为责任人；（四）各类法人及社会组织的办公和经营场所，该单位为责任人；（五）施工现场，施工单位为责任人。
按项核对办理规定
-/
def check_1b4b68a579c9_31 : Rule :=
  ⟨"责任人按下列规定确定：", .standard, ["村（居）民的宅基地、承包地和居住地，村（居）民或者使用人为责任人", "集市、农贸市场，管理者为责任人", "旅游、餐饮、娱乐、商店、公园、广场、公共绿地等公共场所，经营者或管理者为责任人", "各类法人及社会组织的办公和经营场所，该单位为责任人", "施工现场，施工单位为责任人"]⟩
theorem rule_1b4b68a579c9_31 (i : Nat) (e : Evidence) :
    review check_1b4b68a579c9_31 i e = positive check_1b4b68a579c9_31.mode ↔
    e.scope check_1b4b68a579c9_31.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b4b68a579c9_31 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b4b68a579c9_31 i e
example : tests check_1b4b68a579c9_31 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白山市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b127885057a
原文节选
第二十一条（节选）　城市公共供水企业与用户的维护管理责任，按照下列规定划分：（一）非居民用户供水管道支线阀门（不含阀门）至出水口的管道及其附属设施由用户自行维护管理；（二）经城市二次供水改造的居民用户，户内供水管道及其附属设施由用户自行维护管理；（三）未经城市二次供水改造的居民用户，供水管道支线阀门（不含阀门）至出水口的管道及其附属设施由用户自行维护管理。
按项核对办理规定
-/
def check_7c72b167ed04_21 : Rule :=
  ⟨"城市公共供水企业与用户的维护管理责任，按照下列规定划分：", .standard, ["非居民用户供水管道支线阀门（不含阀门）至出水口的管道及其附属设施由用户自行维护管理", "经城市二次供水改造的居民用户，户内供水管道及其附属设施由用户自行维护管理", "未经城市二次供水改造的居民用户，供水管道支线阀门（不含阀门）至出水口的管道及其附属设施由用户自行维护管理"]⟩
theorem rule_7c72b167ed04_21 (i : Nat) (e : Evidence) :
    review check_7c72b167ed04_21 i e = positive check_7c72b167ed04_21.mode ↔
    e.scope check_7c72b167ed04_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_7c72b167ed04_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_7c72b167ed04_21 i e
example : tests check_7c72b167ed04_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白山市室外公共体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04656f015af0
原文节选
第十一条（节选）　室外公共体育设施维护管理责任按照下列原则确定：（一）政府投资建设的室外公共体育设施，由相关乡镇人民政府、街道办事处、村民委员会、居民委员会、公园（广场、景观绿地）管理机构、机关、企业事业单位等接收单位负责维护管理；（二）社会力量投资建设的室外公共体育设施，移交前由建设单位负责维护管理，移交后由接收单位负责维护管理；（三）捐赠的室外公共体育设施，由受捐赠单位负责维护管理；（四）新建、改建、扩建居民住宅区，按照规划建设的室外公共体育设施，属于业主共有的，由业主委托物业服务企业或者其他管理人按照合同约定负责维护管理。
按项核对办理规定
-/
def check_c542d4b2f023_11 : Rule :=
  ⟨"室外公共体育设施维护管理责任按照下列原则确定：", .standard, ["政府投资建设的室外公共体育设施，由相关乡镇人民政府、街道办事处、村民委员会、居民委员会、公园（广场、景观绿地）管理机构、机关、企业事业单位等接收单位负责维护管理", "社会力量投资建设的室外公共体育设施，移交前由建设单位负责维护管理，移交后由接收单位负责维护管理", "捐赠的室外公共体育设施，由受捐赠单位负责维护管理", "新建、改建、扩建居民住宅区，按照规划建设的室外公共体育设施，属于业主共有的，由业主委托物业服务企业或者其他管理人按照合同约定负责维护管理"]⟩
theorem rule_c542d4b2f023_11 (i : Nat) (e : Evidence) :
    review check_c542d4b2f023_11 i e = positive check_c542d4b2f023_11.mode ↔
    e.scope check_c542d4b2f023_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c542d4b2f023_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c542d4b2f023_11 i e
example : tests check_c542d4b2f023_11 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017739819c684475
原文节选
第八条（节选）　禁止制造、销售、焚烧、抛撒下列封建迷信祭祀用品：（一）各类烧纸、冥钞、纸钱；（二）用于祭祀焚烧的纸人纸马、摇钱树、金山银山、锡箔元宝、宅院等纸扎实物；（三）其他封建迷信祭祀用品。
按项核对明列禁止
-/
def check_4dbe3a627dbe_8 : Rule :=
  ⟨"禁止制造、销售、焚烧、抛撒下列封建迷信祭祀用品：", .ban, ["各类烧纸、冥钞、纸钱", "用于祭祀焚烧的纸人纸马、摇钱树、金山银山、锡箔元宝、宅院等纸扎实物", "其他封建迷信祭祀用品"]⟩
theorem rule_4dbe3a627dbe_8 (i : Nat) (e : Evidence) :
    review check_4dbe3a627dbe_8 i e = positive check_4dbe3a627dbe_8.mode ↔
    e.scope check_4dbe3a627dbe_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_4dbe3a627dbe_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_4dbe3a627dbe_8 i e
example : tests check_4dbe3a627dbe_8 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882498f9f40461
原文节选
第十八条（节选）　倡导节约适度、绿色低碳、文明健康的生活方式，践行下列文明行为：（一）低碳生活，节约水、电、气等资源，使用节能和可循环利用的产品，减少使用塑料购物袋、一次性餐具；（二）绿色出行，优先选择骑行或者乘坐公共交通工具；（三）移风易俗，文明办理婚丧嫁娶事宜，喜事新办、丧事简办；（四）其他有益于促进社会文明进步的行为。
按项核对政策支持
-/
def check_bc323a212755_18 : Rule :=
  ⟨"倡导节约适度、绿色低碳、文明健康的生活方式，践行下列文明行为：", .support, ["低碳生活，节约水、电、气等资源，使用节能和可循环利用的产品，减少使用塑料购物袋、一次性餐具", "绿色出行，优先选择骑行或者乘坐公共交通工具", "移风易俗，文明办理婚丧嫁娶事宜，喜事新办、丧事简办", "其他有益于促进社会文明进步的行为"]⟩
theorem rule_bc323a212755_18 (i : Nat) (e : Evidence) :
    review check_bc323a212755_18 i e = positive check_bc323a212755_18.mode ↔
    e.scope check_bc323a212755_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc323a212755_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc323a212755_18 i e
example : tests check_bc323a212755_18 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《白山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410be5239486d
原文节选
第十五条（节选）　海绵城市设施运营维护责任主体应当按照下列规定确定：（一）市政道路、市政园林绿地、市政排水设施等项目的海绵城市设施，由相关行政主管部门负责运营维护；（二）公共建筑、商业楼宇、住宅小区等项目的海绵城市设施，由所有权人、使用权人或者履行管理职责的单位负责运营维护。
按项核对办理要求
-/
def check_521d6bdf6a3e_15 : Rule :=
  ⟨"海绵城市设施运营维护责任主体应当按照下列规定确定：", .duty, ["市政道路、市政园林绿地、市政排水设施等项目的海绵城市设施，由相关行政主管部门负责运营维护", "公共建筑、商业楼宇、住宅小区等项目的海绵城市设施，由所有权人、使用权人或者履行管理职责的单位负责运营维护"]⟩
theorem rule_521d6bdf6a3e_15 (i : Nat) (e : Evidence) :
    review check_521d6bdf6a3e_15 i e = positive check_521d6bdf6a3e_15.mode ↔
    e.scope check_521d6bdf6a3e_15.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_521d6bdf6a3e_15 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_521d6bdf6a3e_15 i e
example : tests check_521d6bdf6a3e_15 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
