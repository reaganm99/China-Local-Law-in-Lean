import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第二十七条（节选）　利用自动设备现场制作食品并销售的，食品经营者应当在自动设备的显著位置公示经营者名称、住所、联系方式、食品经营许可证或者登记、备案凭证等信息。
条件义务
-/
def check_715ec9a2c2e1_27 : Clause := .duty "利用自动设备现场制作食品并销售的" "食品经营者" "在自动设备的显著位置公示经营者名称、住所、联系方式、食品经营许可证或者登记、备案凭证等信息"
theorem rule_715ec9a2c2e1_27 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_27 f = .opposed ↔ Opposed check_715ec9a2c2e1_27 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第三十条（节选）　集中用餐单位从供餐单位订餐的，应当从取得食品生产经营许可的企业订购。
条件义务
-/
def check_715ec9a2c2e1_30 : Clause := .duty "集中用餐单位从供餐单位订餐的" "" "从取得食品生产经营许可的企业订购"
theorem rule_715ec9a2c2e1_30 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_30 f = .opposed ↔ Opposed check_715ec9a2c2e1_30 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf405c27259a
原文节选
第四十二条（节选）　网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的，应当依法履行网络食品交易第三方平台提供者的义务。
条件义务
-/
def check_715ec9a2c2e1_42 : Clause := .duty "网络社交、网络直播等网络服务提供者为食品生产经营者提供网络经营场所、商品浏览、订单生成、在线支付等网络交易平台服务的" "" "依法履行网络食品交易第三方平台提供者的义务"
theorem rule_715ec9a2c2e1_42 (f : Key → Fact) :
    evaluate check_715ec9a2c2e1_42 f = .opposed ↔ Opposed check_715ec9a2c2e1_42 f :=
  opposed_iff _ _
example : probes check_715ec9a2c2e1_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第十条（节选）　食品小作坊、小餐饮申请食品生产经营许可的，食品药品监督管理部门应当依照《中华人民共和国食品安全法》等法律、法规办理。
条件义务
-/
def check_9ca261700e48_10 : Clause := .duty "食品小作坊、小餐饮申请食品生产经营许可的" "食品药品监督管理部门" "依照《中华人民共和国食品安全法》等法律、法规办理"
theorem rule_9ca261700e48_10 (f : Key → Fact) :
    evaluate check_9ca261700e48_10 f = .opposed ↔ Opposed check_9ca261700e48_10 f :=
  opposed_iff _ _
example : probes check_9ca261700e48_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二十八条（节选）　乡镇人民政府、街道办事处发现食品摊点未办理食品摊点信息公示卡的，应当告知其及时办理。
条件义务
-/
def check_9ca261700e48_28 : Clause := .duty "乡镇人民政府、街道办事处发现食品摊点未办理食品摊点信息公示卡的" "" "告知其及时办理"
theorem rule_9ca261700e48_28 (f : Key → Fact) :
    evaluate check_9ca261700e48_28 f = .opposed ↔ Opposed check_9ca261700e48_28 f :=
  opposed_iff _ _
example : probes check_9ca261700e48_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f04947c7d2462
原文节选
第十二条（节选）　专项规划涉及黄河流域国土空间利用的，应当与黄河流域国土空间规划相衔接。
条件义务
-/
def check_74cfe4940d55_12 : Clause := .duty "专项规划涉及黄河流域国土空间利用的" "" "与黄河流域国土空间规划相衔接"
theorem rule_74cfe4940d55_12 (f : Key → Fact) :
    evaluate check_74cfe4940d55_12 f = .opposed ↔ Opposed check_74cfe4940d55_12 f :=
  opposed_iff _ _
example : probes check_74cfe4940d55_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3defd9a321b
原文节选
第二十六条（节选）　因南水北调等需要增加东平湖运用功能的，应当按照国家和省的有关规定执行。
条件义务
-/
def check_538932b88f87_26 : Clause := .duty "因南水北调等需要增加东平湖运用功能的" "" "按照国家和省的有关规定执行"
theorem rule_538932b88f87_26 (f : Key → Fact) :
    evaluate check_538932b88f87_26 f = .opposed ↔ Opposed check_538932b88f87_26 f :=
  opposed_iff _ _
example : probes check_538932b88f87_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省黄河防汛条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c3dc64a33d2a
原文节选
第三十五条（节选）　砍伐林木的，应当在灾情结束后依法向林业主管部门补办手续。
条件义务
-/
def check_cf0311615987_35 : Clause := .duty "砍伐林木的" "" "在灾情结束后依法向林业主管部门补办手续"
theorem rule_cf0311615987_35 (f : Key → Fact) :
    evaluate check_cf0311615987_35 f = .opposed ↔ Opposed check_cf0311615987_35 f :=
  opposed_iff _ _
example : probes check_cf0311615987_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《山东省齐长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea13c3580fd3
原文节选
第二十条（节选）　工程建设涉及到齐长城的，应当绕过齐长城。
条件义务
-/
def check_9b110b0239be_20 : Clause := .duty "工程建设涉及到齐长城的" "" "绕过齐长城"
theorem rule_9b110b0239be_20 (f : Key → Fact) :
    evaluate check_9b110b0239be_20 f = .opposed ↔ Opposed check_9b110b0239be_20 f :=
  opposed_iff _ _
example : probes check_9b110b0239be_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
