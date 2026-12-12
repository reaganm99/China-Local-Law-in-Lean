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

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第四十四条（节选）　人民检察院对于未成年犯罪嫌疑人决定不起诉或者附条件不起诉的，应当对不起诉的未成年人开展必要的教育。
条件义务
-/
def check_7748fcb17c58_44 : Clause := .duty "人民检察院对于未成年犯罪嫌疑人决定不起诉或者附条件不起诉的" "" "对不起诉的未成年人开展必要的教育"
theorem rule_7748fcb17c58_44 (f : Key → Fact) :
    evaluate check_7748fcb17c58_44 f = .opposed ↔ Opposed check_7748fcb17c58_44 f :=
  opposed_iff _ _
example : probes check_7748fcb17c58_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十一条（节选）　对举报的食品安全违法行为查证属实的，应当按照相关规定给予奖励。
条件义务
-/
def check_19272fb95564_11 : Clause := .duty "对举报的食品安全违法行为查证属实的" "" "按照相关规定给予奖励"
theorem rule_19272fb95564_11 (f : Key → Fact) :
    evaluate check_19272fb95564_11 f = .opposed ↔ Opposed check_19272fb95564_11 f :=
  opposed_iff _ _
example : probes check_19272fb95564_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第二十七条（节选）　在许可和备案的保健食品经营场所外举办保健食品宣传推介活动的，不得现场销售。
条件禁止
-/
def check_19272fb95564_27 : Clause := .ban "在许可和备案的保健食品经营场所外举办保健食品宣传推介活动的" "" "现场销售"
theorem rule_19272fb95564_27 (f : Key → Fact) :
    evaluate check_19272fb95564_27 f = .opposed ↔ Opposed check_19272fb95564_27 f :=
  opposed_iff _ _
example : probes check_19272fb95564_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第四十八条（节选）　乡镇人民政府、街道办事处接到举报或者发现食品小作坊、小餐饮和食品摊贩存在食品安全违法行为的，应当及时通报并协助食品安全监督管理等部门做好食品小作坊、小餐饮和食品摊贩的监督管理工作。
条件义务
-/
def check_19272fb95564_48 : Clause := .duty "乡镇人民政府、街道办事处接到举报或者发现食品小作坊、小餐饮和食品摊贩存在食品安全违法行为的" "" "及时通报并协助食品安全监督管理等部门做好食品小作坊、小餐饮和食品摊贩的监督管理工作"
theorem rule_19272fb95564_48 (f : Key → Fact) :
    evaluate check_19272fb95564_48 f = .opposed ↔ Opposed check_19272fb95564_48 f :=
  opposed_iff _ _
example : probes check_19272fb95564_48 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十四条（节选）　符合许可条件的，应当颁发食品小作坊许可证。
条件义务
-/
def check_19272fb95564_54 : Clause := .duty "符合许可条件的" "" "颁发食品小作坊许可证"
theorem rule_19272fb95564_54 (f : Key → Fact) :
    evaluate check_19272fb95564_54 f = .opposed ↔ Opposed check_19272fb95564_54 f :=
  opposed_iff _ _
example : probes check_19272fb95564_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十六条（节选）　符合许可条件的，应当颁发小餐饮许可证。
条件义务
-/
def check_19272fb95564_56 : Clause := .duty "符合许可条件的" "" "颁发小餐饮许可证"
theorem rule_19272fb95564_56 (f : Key → Fact) :
    evaluate check_19272fb95564_56 f = .opposed ↔ Opposed check_19272fb95564_56 f :=
  opposed_iff _ _
example : probes check_19272fb95564_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第六十八条（节选）　食品生产经营者未主动履行的，食品安全监督管理部门应当责令其履行。
条件义务
-/
def check_19272fb95564_68 : Clause := .duty "食品生产经营者未主动履行的" "食品安全监督管理部门" "责令其履行"
theorem rule_19272fb95564_68 (f : Key → Fact) :
    evaluate check_19272fb95564_68 f = .opposed ↔ Opposed check_19272fb95564_68 f :=
  opposed_iff _ _
example : probes check_19272fb95564_68 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第七十二条（节选）　通过网络食品交易第三方平台购买样品的，应当同时将检验结果通知网络食品交易第三方平台提供者。
条件义务
-/
def check_19272fb95564_72 : Clause := .duty "通过网络食品交易第三方平台购买样品的" "" "同时将检验结果通知网络食品交易第三方平台提供者"
theorem rule_19272fb95564_72 (f : Key → Fact) :
    evaluate check_19272fb95564_72 f = .opposed ↔ Opposed check_19272fb95564_72 f :=
  opposed_iff _ _
example : probes check_19272fb95564_72 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十八条（节选）　园区内的企业必须遵守环境保护的法律、法规，并且使用清洁能源。
并列义务
-/
def check_680d457bf860_28 : Clause := .both "园区内的企业" "遵守环境保护的法律、法规" "使用清洁能源"
theorem rule_680d457bf860_28 (f : Key → Fact) :
    evaluate check_680d457bf860_28 f = .opposed ↔ Opposed check_680d457bf860_28 f :=
  opposed_iff _ _
example : probes check_680d457bf860_28 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第八条（节选）　港口建设需要使用港口岸线的，应当提出申请。
条件义务
-/
def check_82fe368a224f_8 : Clause := .duty "港口建设需要使用港口岸线的" "" "提出申请"
theorem rule_82fe368a224f_8 (f : Key → Fact) :
    evaluate check_82fe368a224f_8 f = .opposed ↔ Opposed check_82fe368a224f_8 f :=
  opposed_iff _ _
example : probes check_82fe368a224f_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十四条（节选）　从事船舶港口服务、港口设施设备和机械租赁维修以及港口理货业务的，应当按照国家有关规定向市港航管理部门办理备案。
条件义务
-/
def check_82fe368a224f_14 : Clause := .duty "从事船舶港口服务、港口设施设备和机械租赁维修以及港口理货业务的" "" "按照国家有关规定向市港航管理部门办理备案"
theorem rule_82fe368a224f_14 (f : Key → Fact) :
    evaluate check_82fe368a224f_14 f = .opposed ↔ Opposed check_82fe368a224f_14 f :=
  opposed_iff _ _
example : probes check_82fe368a224f_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
