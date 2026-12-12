import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第二十一条（节选）　向市人民代表大会提出法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_4bf95396d49a_21 : Rule := ⟨"向市人民代表大会提出法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_4bf95396d49a_21 (e : Evidence) :
    review check_4bf95396d49a_21 e = .met ↔ fulfilled check_4bf95396d49a_21 e :=
  met_iff check_4bf95396d49a_21 e
example : tests check_4bf95396d49a_21 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市制定法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921ca5b588656e
原文节选
第五十七条（节选）　市人民代表大会专门委员会和常务委员会工作机构，应当根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时组织法规清理，并提出清理情况的报告；
并列行为核对
-/
def check_4bf95396d49a_57 : Rule := ⟨"市人民代表大会专门委员会和常务委员会工作机构，", "根据维护法制统一的原则和改革发展的需要，按照各自的职责范围，适时组织法规清理", .none, "提出清理情况的报告"⟩
theorem rule_4bf95396d49a_57 (e : Evidence) :
    review check_4bf95396d49a_57 e = .met ↔ fulfilled check_4bf95396d49a_57 e :=
  met_iff check_4bf95396d49a_57 e
example : tests check_4bf95396d49a_57 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第十八条（节选）　变更、取消已向社会公布的大型活动的，承办者应当通过报纸、电视、广播等媒体及时予以公告，并做好善后工作。
并列行为核对
-/
def check_c0a529df17ad_18 : Rule := ⟨"变更、取消已向社会公布的大型活动的，承办者", "通过报纸、电视、广播等媒体及时予以公告", .none, "做好善后工作"⟩
theorem rule_c0a529df17ad_18 (e : Evidence) :
    review check_c0a529df17ad_18 e = .met ↔ fulfilled check_c0a529df17ad_18 e :=
  met_iff check_c0a529df17ad_18 e
example : tests check_c0a529df17ad_18 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e314752215
原文节选
第二十六条（节选）　大型活动举办过程中发生突发事件的，大型活动承办者应当启动突发事件应急预案，按照预案实施各项措施，并按照相关规定向政府有关部门报告。
并列行为核对
-/
def check_c0a529df17ad_26 : Rule := ⟨"大型活动举办过程中发生突发事件的，大型活动承办者", "启动突发事件应急预案，按照预案实施各项措施", .none, "按照相关规定向政府有关部门报告"⟩
theorem rule_c0a529df17ad_26 (e : Evidence) :
    review check_c0a529df17ad_26 e = .met ↔ fulfilled check_c0a529df17ad_26 e :=
  met_iff check_c0a529df17ad_26 e
example : tests check_c0a529df17ad_26 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市律师执业保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e30c1f220c
原文节选
第二十条（节选）　人民法院向被告人送达起诉书副本告知被告人辩护权时，被告人已委托辩护律师的，人民法院应当将被告人已委托辩护律师的情况在送达回证上载明，并通知辩护律师案件已移送至法院审理。
并列行为核对
-/
def check_13467acd212a_20 : Rule := ⟨"人民法院向被告人送达起诉书副本告知被告人辩护权时，被告人已委托辩护律师的，人民法院", "将被告人已委托辩护律师的情况在送达回证上载明", .none, "通知辩护律师案件已移送至法院审理"⟩
theorem rule_13467acd212a_20 (e : Evidence) :
    review check_13467acd212a_20 e = .met ↔ fulfilled check_13467acd212a_20 e :=
  met_iff check_13467acd212a_20 e
example : tests check_13467acd212a_20 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市文明行为条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac01780021310919d4
原文节选
第四十条（节选）　市精神文明建设委员会办公室应当对列入重点治理清单的不文明行为治理年度工作情况进行通报，并向社会公布。
并列公开核对
-/
def check_a7368e6db50d_40 : Rule := ⟨"市精神文明建设委员会办公室", "对列入重点治理清单的不文明行为治理年度工作情况进行通报", .audience "向社会", "公布"⟩
theorem rule_a7368e6db50d_40 (e : Evidence) :
    review check_a7368e6db50d_40 e = .met ↔ fulfilled check_a7368e6db50d_40 e :=
  met_iff check_a7368e6db50d_40 e
example : tests check_a7368e6db50d_40 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《珠海市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
原文节选
第三十三条（节选）　承担海上搜救任务的成员单位应当按照市海上搜救中心的要求，及时派出船舶、设施、航空器参加搜救行动，并接受现场统一指挥。
并列行为核对
-/
def check_3c4dcfe661fa_33 : Rule := ⟨"承担海上搜救任务的成员单位", "按照市海上搜救中心的要求，及时派出船舶、设施、航空器参加搜救行动", .none, "接受现场统一指挥"⟩
theorem rule_3c4dcfe661fa_33 (e : Evidence) :
    review check_3c4dcfe661fa_33 e = .met ↔ fulfilled check_3c4dcfe661fa_33 e :=
  met_iff check_3c4dcfe661fa_33 e
example : tests check_3c4dcfe661fa_33 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284d27950bea
原文节选
第九条（节选）　珠海港港口总体规划和各港区规划必须按期修编，并按照规定的审批程序报批。
并列行为核对
-/
def check_4ad8bd349c7e_9 : Rule := ⟨"珠海港港口总体规划和各港区规划", "按期修编", .none, "按照规定的审批程序报批"⟩
theorem rule_4ad8bd349c7e_9 (e : Evidence) :
    review check_4ad8bd349c7e_9 e = .met ↔ fulfilled check_4ad8bd349c7e_9 e :=
  met_iff check_4ad8bd349c7e_9 e
example : tests check_4ad8bd349c7e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《珠海市防治船舶污染水域条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec005c25768a4
原文节选
第十二条（节选）　依法获得船舶油料供受作业资质的经营人，应当向主管部门备案，并在作业前向主管部门报告。
并列行为核对
-/
def check_0624062ffdf0_12 : Rule := ⟨"依法获得船舶油料供受作业资质的经营人，", "向主管部门备案", .none, "在作业前向主管部门报告"⟩
theorem rule_0624062ffdf0_12 (e : Evidence) :
    review check_0624062ffdf0_12 e = .met ↔ fulfilled check_0624062ffdf0_12 e :=
  met_iff check_0624062ffdf0_12 e
example : tests check_0624062ffdf0_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
