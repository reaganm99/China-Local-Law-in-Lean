import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第八条（节选）　自然资源主管部门应当将下列基础设施和配套公共服务设施的建设要求，列入住宅小区建设项目的规划条件：（一）停放汽车的车位、车库；（二）摩托车、自行车、电动自行车停车场所，以及电动自行车、汽车充电场所和设施；（三）全民健身设施；（四）物业管理用房；（五）法律、法规规定的其他应当列入规划条件的设施。
按项核对办理要求
-/
def check_59faf37ad97a_8 : Rule :=
  ⟨"自然资源主管部门应当将下列基础设施和配套公共服务设施的建设要求，列入住宅小区建设项目的规划条件：", .duty, ["停放汽车的车位、车库", "摩托车、自行车、电动自行车停车场所，以及电动自行车、汽车充电场所和设施", "全民健身设施", "物业管理用房", "法律、法规规定的其他应当列入规划条件的设施"]⟩
theorem rule_59faf37ad97a_8 (i : Nat) (e : Evidence) :
    review check_59faf37ad97a_8 i e = positive check_59faf37ad97a_8.mode ↔
    e.scope check_59faf37ad97a_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_59faf37ad97a_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_59faf37ad97a_8 i e
example : tests check_59faf37ad97a_8 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上饶市公共体育设施管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6d1e57bd14d1
原文节选
第十条（节选）　公共体育设施按照下列规定明确管理维护责任：（一）政府投资建设有运营或者管理单位的，由运营或者管理单位负责；（二）社会捐赠或者彩票公益金资助建设的，由接受捐赠或者接受资助的单位负责；（三）社会力量举办的，由产权人或者其确定的单位负责；（四）居住区配套建设，有物业服务人提供服务的，按照国家、省和本市有关规定和物业服务合同确定。
按项核对办理规定
-/
def check_1d4c3836d242_10 : Rule :=
  ⟨"公共体育设施按照下列规定明确管理维护责任：", .standard, ["政府投资建设有运营或者管理单位的，由运营或者管理单位负责", "社会捐赠或者彩票公益金资助建设的，由接受捐赠或者接受资助的单位负责", "社会力量举办的，由产权人或者其确定的单位负责", "居住区配套建设，有物业服务人提供服务的，按照国家、省和本市有关规定和物业服务合同确定"]⟩
theorem rule_1d4c3836d242_10 (i : Nat) (e : Evidence) :
    review check_1d4c3836d242_10 i e = positive check_1d4c3836d242_10.mode ↔
    e.scope check_1d4c3836d242_10.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1d4c3836d242_10 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1d4c3836d242_10 i e
example : tests check_1d4c3836d242_10 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第三十五条（节选）　历史建筑可以通过下列方式进行保护性利用：（一）开办博物馆、陈列馆、图书馆、美术馆、纪念馆；（二）开设民间艺术、传统工艺、民俗文化、非物质文化遗产展示和传习场所；（三）开办教育培训、文化创意基地；（四）开办民宿；（五）开发为旅游景点；（六）其他保护性利用方式。
按项核对可选方式
-/
def check_1df13cb0f7ea_35 : Rule :=
  ⟨"历史建筑可以通过下列方式进行保护性利用：", .option, ["开办博物馆、陈列馆、图书馆、美术馆、纪念馆", "开设民间艺术、传统工艺、民俗文化、非物质文化遗产展示和传习场所", "开办教育培训、文化创意基地", "开办民宿", "开发为旅游景点", "其他保护性利用方式"]⟩
theorem rule_1df13cb0f7ea_35 (i : Nat) (e : Evidence) :
    review check_1df13cb0f7ea_35 i e = positive check_1df13cb0f7ea_35.mode ↔
    e.scope check_1df13cb0f7ea_35.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1df13cb0f7ea_35 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1df13cb0f7ea_35 i e
example : tests check_1df13cb0f7ea_35 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《上饶市弋阳腔保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e54fe0986e7a
原文节选
第三条（节选）　下列具有历史、文学、美学、艺术价值的弋阳腔表现形式以及相关的资料和实物，应当予以保护：（一）弋阳腔的声腔、曲牌、音乐和传统表演形式；（二）弋阳腔的代表性剧目、剧本；（三）弋阳腔的化妆技艺以及脸谱、盔头、服饰、布景、道具、乐器等制作技艺；（四）与弋阳腔相关的历史资料以及器具实物；（五）弋阳腔演出的特有戏台；（六）弋阳腔特有的礼仪；（七）与弋阳腔相关的其他保护传承对象。
按项核对办理要求
-/
def check_40f0c8934f18_3 : Rule :=
  ⟨"下列具有历史、文学、美学、艺术价值的弋阳腔表现形式以及相关的资料和实物，应当予以保护：", .duty, ["弋阳腔的声腔、曲牌、音乐和传统表演形式", "弋阳腔的代表性剧目、剧本", "弋阳腔的化妆技艺以及脸谱、盔头、服饰、布景、道具、乐器等制作技艺", "与弋阳腔相关的历史资料以及器具实物", "弋阳腔演出的特有戏台", "弋阳腔特有的礼仪", "与弋阳腔相关的其他保护传承对象"]⟩
theorem rule_40f0c8934f18_3 (i : Nat) (e : Evidence) :
    review check_40f0c8934f18_3 i e = positive check_40f0c8934f18_3.mode ↔
    e.scope check_40f0c8934f18_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_40f0c8934f18_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_40f0c8934f18_3 i e
example : tests check_40f0c8934f18_3 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
