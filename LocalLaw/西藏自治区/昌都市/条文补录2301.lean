import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第三十六条（节选）　列入常务委员会会议议程的地方性法规案，在常务委员会会议审议前，有关的专门委员会应当对制定地方性法规的必要性、可行性、合法性、合理性进行审议，并提出审议意见的报告。
并列行为核对
-/
def check_b1817d99a17d_36 : Rule := ⟨"列入常务委员会会议议程的地方性法规案，在常务委员会会议审议前，有关的专门委员会", "对制定地方性法规的必要性、可行性、合法性、合理性进行审议", .none, "提出审议意见的报告"⟩
theorem rule_b1817d99a17d_36 (e : Evidence) :
    review check_b1817d99a17d_36 e = .met ↔ fulfilled check_b1817d99a17d_36 e :=
  met_iff check_b1817d99a17d_36 e
example : tests check_b1817d99a17d_36 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第七条（节选）　城市绿化规划是城市总体规划和社会经济发展规划的组成部分，市人民政府应当组织市城市规划主管部门和市城市绿化主管部门等共同编制，并将绿化工作经费纳入本级财政预算。
并列行为核对
-/
def check_31bf17b1427c_7 : Rule := ⟨"城市绿化规划是城市总体规划和社会经济发展规划的组成部分，市人民政府", "组织市城市规划主管部门和市城市绿化主管部门等共同编制", .none, "将绿化工作经费纳入本级财政预算"⟩
theorem rule_31bf17b1427c_7 (e : Evidence) :
    review check_31bf17b1427c_7 e = .met ↔ fulfilled check_31bf17b1427c_7 e :=
  met_iff check_31bf17b1427c_7 e
example : tests check_31bf17b1427c_7 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十八条（节选）　机关、企事业单位、社会团体和个体工商户应当使用密闭式垃圾收集容器收集垃圾，并按照规定的时间、地点和方式倾倒生活垃圾。
并列行为核对
-/
def check_aca150766727_38 : Rule := ⟨"机关、企事业单位、社会团体和个体工商户", "使用密闭式垃圾收集容器收集垃圾", .none, "按照规定的时间、地点和方式倾倒生活垃圾"⟩
theorem rule_aca150766727_38 (e : Evidence) :
    review check_aca150766727_38 e = .met ↔ fulfilled check_aca150766727_38 e :=
  met_iff check_aca150766727_38 e
example : tests check_aca150766727_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第三十九条（节选）　运输垃圾、渣土、灰浆等散装、流体物料的车辆应当防止物料遗撒造成扬尘污染，并按照市容环境卫生主管部门规定的路线行驶。
并列行为核对
-/
def check_aca150766727_39 : Rule := ⟨"运输垃圾、渣土、灰浆等散装、流体物料的车辆", "防止物料遗撒造成扬尘污染", .none, "按照市容环境卫生主管部门规定的路线行驶"⟩
theorem rule_aca150766727_39 (e : Evidence) :
    review check_aca150766727_39 e = .met ↔ fulfilled check_aca150766727_39 e :=
  met_iff check_aca150766727_39 e
example : tests check_aca150766727_39 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第四十八条（节选）　设置建筑垃圾、渣土消纳场所的，应当由市容环境卫生主管部门会同有关部门进行统一规划、统筹建设，并符合相关技术规范标准。
并列行为核对
-/
def check_aca150766727_48 : Rule := ⟨"设置建筑垃圾、渣土消纳场所的，", "由市容环境卫生主管部门会同有关部门进行统一规划、统筹建设", .none, "符合相关技术规范标准"⟩
theorem rule_aca150766727_48 (e : Evidence) :
    review check_aca150766727_48 e = .met ↔ fulfilled check_aca150766727_48 e :=
  met_iff check_aca150766727_48 e
example : tests check_aca150766727_48 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第五十六条（节选）　市容环境卫生主管部门工作人员在执法时应当持证上岗，并做到严格规范公正文明执法。
并列行为核对
-/
def check_aca150766727_56 : Rule := ⟨"市容环境卫生主管部门工作人员在执法时", "持证上岗", .none, "做到严格规范公正文明执法"⟩
theorem rule_aca150766727_56 (e : Evidence) :
    review check_aca150766727_56 e = .met ↔ fulfilled check_aca150766727_56 e :=
  met_iff check_aca150766727_56 e
example : tests check_aca150766727_56 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第十一条（节选）　在可采区、可采期内，因防洪、河势改变、水工程建设、水生态环境遭受严重改变以及有重大水上活动等情形不宜采砂的，市、县（区）人民政府水行政主管部门应当划定临时禁采区、规定临时禁采期，报同级人民政府批准后向社会公告，并设立明显的临时禁采区标志。
并列行为核对
-/
def check_0bb8b763f17f_11 : Rule := ⟨"在可采区、可采期内，因防洪、河势改变、水工程建设、水生态环境遭受严重改变以及有重大水上活动等情形不宜采砂的，市、县（区）人民政府水行政主管部门", "划定临时禁采区、规定临时禁采期，报同级人民政府批准后向社会公告", .none, "设立明显的临时禁采区标志"⟩
theorem rule_0bb8b763f17f_11 (e : Evidence) :
    review check_0bb8b763f17f_11 e = .met ↔ fulfilled check_0bb8b763f17f_11 e :=
  met_iff check_0bb8b763f17f_11 e
example : tests check_0bb8b763f17f_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第十五条（节选）　市、县（区）人民政府应当根据红色资源保护需要，对不可移动红色资源划定保护范围，并向社会公布。
并列公开核对
-/
def check_4524668c2df9_15 : Rule := ⟨"市、县（区）人民政府", "根据红色资源保护需要，对不可移动红色资源划定保护范围", .audience "向社会", "公布"⟩
theorem rule_4524668c2df9_15 (e : Evidence) :
    review check_4524668c2df9_15 e = .met ↔ fulfilled check_4524668c2df9_15 e :=
  met_iff check_4524668c2df9_15 e
example : tests check_4524668c2df9_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第十一条（节选）　市、县（区）人民政府水行政主管部门应当会同生态环境等部门拟定和调整饮用水水源地名录，报本级人民政府核准后向社会公布名录和管理单位，并定期组织开展饮用水水源地安全评估。
并列时效核对
-/
def check_a12d7e6b2700_11 : Rule := ⟨"市、县（区）人民政府水行政主管部门", "会同生态环境等部门拟定和调整饮用水水源地名录，报本级人民政府核准后向社会公布名录和管理单位", .timing "定期", "组织开展饮用水水源地安全评估"⟩
theorem rule_a12d7e6b2700_11 (e : Evidence) :
    review check_a12d7e6b2700_11 e = .met ↔ fulfilled check_a12d7e6b2700_11 e :=
  met_iff check_a12d7e6b2700_11 e
example : tests check_a12d7e6b2700_11 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
