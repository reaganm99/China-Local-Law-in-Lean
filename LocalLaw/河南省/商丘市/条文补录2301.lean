import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《商丘市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01727480d81c2ca1
原文节选
第六条（节选）　市、县（市、区）人民政府及其有关部门应当推进本行政区域政务服务大厅标准化建设，编制并向社会公开政府服务行政权力事项和公共服务事项的标准化工作流程和办事指南，
并列公开核对
-/
def check_fb1d9cc573bc_6 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "推进本行政区域政务服务大厅标准化建设，编制", .audience "向社会", "公开政府服务行政权力事项和公共服务事项的标准化工作流程和办事指南"⟩
theorem rule_fb1d9cc573bc_6 (e : Evidence) :
    review check_fb1d9cc573bc_6 e = .met ↔ fulfilled check_fb1d9cc573bc_6 e :=
  met_iff check_fb1d9cc573bc_6 e
example : tests check_fb1d9cc573bc_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第六条（节选）　城市公共供水企业应当根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报市、县（市）人民政府备案，并定期进行演练。
并列时效核对
-/
def check_ec39fe8976c3_6 : Rule := ⟨"城市公共供水企业", "根据所在地饮用水安全突发事件应急预案，制定相应的突发事件应急预案，报市、县（市）人民政府备案", .timing "定期", "进行演练"⟩
theorem rule_ec39fe8976c3_6 (e : Evidence) :
    review check_ec39fe8976c3_6 e = .met ↔ fulfilled check_ec39fe8976c3_6 e :=
  met_iff check_ec39fe8976c3_6 e
example : tests check_ec39fe8976c3_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第二十八条（节选）　环卫、园林绿化、市政等公共用水，应当在指定的时段、地点取水，并按照规定缴纳水费。
并列行为核对
-/
def check_ec39fe8976c3_28 : Rule := ⟨"环卫、园林绿化、市政等公共用水，", "在指定的时段、地点取水", .none, "按照规定缴纳水费"⟩
theorem rule_ec39fe8976c3_28 (e : Evidence) :
    review check_ec39fe8976c3_28 e = .met ↔ fulfilled check_ec39fe8976c3_28 e :=
  met_iff check_ec39fe8976c3_28 e
example : tests check_ec39fe8976c3_28 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《商丘市城市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
原文节选
第三十二条（节选）　价格行政主管部门调整城市居民生活用水，应当依法审核、组织听证，并向社会公布水价调整方案。
并列公开核对
-/
def check_ec39fe8976c3_32 : Rule := ⟨"价格行政主管部门调整城市居民生活用水，", "依法审核、组织听证", .audience "向社会", "公布水价调整方案"⟩
theorem rule_ec39fe8976c3_32 (e : Evidence) :
    review check_ec39fe8976c3_32 e = .met ↔ fulfilled check_ec39fe8976c3_32 e :=
  met_iff check_ec39fe8976c3_32 e
example : tests check_ec39fe8976c3_32 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《商丘市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196cc7964005b71
原文节选
第十六条（节选）　市、县（市、区）人民政府以及乡镇人民政府、街道办事处应当加强本区域内淮海战役不可移动红色物质资源建设控制地带的秩序管理，并对周边道路、街区景观进行综合整治，
并列行为核对
-/
def check_797cf8e6ff6f_16 : Rule := ⟨"市、县（市、区）人民政府以及乡镇人民政府、街道办事处", "加强本区域内淮海战役不可移动红色物质资源建设控制地带的秩序管理", .none, "对周边道路、街区景观进行综合整治"⟩
theorem rule_797cf8e6ff6f_16 (e : Evidence) :
    review check_797cf8e6ff6f_16 e = .met ↔ fulfilled check_797cf8e6ff6f_16 e :=
  met_iff check_797cf8e6ff6f_16 e
example : tests check_797cf8e6ff6f_16 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
