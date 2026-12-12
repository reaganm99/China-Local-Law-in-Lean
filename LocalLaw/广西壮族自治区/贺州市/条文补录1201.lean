import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十四条（节选）　依法实施迁移或者拆除历史建筑，建设单位应当按照基本建设程序的规定办理相关手续，
依指定依据办理
-/
def check_cea88217bc4f_34 : Rule := ⟨.basis, "依法实施迁移或者拆除历史建筑，建设单位", "按照基本建设程序的规定", "办理相关手续"⟩
theorem rule_cea88217bc4f_34 (e : Evidence) :
    review check_cea88217bc4f_34 e = .complete ↔ fulfilled check_cea88217bc4f_34 e :=
  complete_iff check_cea88217bc4f_34 e
example : tests check_cea88217bc4f_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第三十五条（节选）　历史建筑因不可抗力或者受到其他影响发生损毁危险的，保护责任人应当立即采取保护措施，
立即办理
-/
def check_cea88217bc4f_35 : Rule := ⟨.time, "历史建筑因不可抗力或者受到其他影响发生损毁危险的，保护责任人", "立即", "采取保护措施"⟩
theorem rule_cea88217bc4f_35 (e : Evidence) :
    review check_cea88217bc4f_35 e = .complete ↔ fulfilled check_cea88217bc4f_35 e :=
  complete_iff check_cea88217bc4f_35 e
example : tests check_cea88217bc4f_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第六条（节选）　市、县（区）公安机关、农业农村、城市管理等部门应当向社会公布投诉举报方式，
社会公开
-/
def check_70207eab974d_6 : Rule := ⟨.publicNotice, "市、县（区）公安机关、农业农村、城市管理等部门", "向社会", "公布投诉举报方式"⟩
theorem rule_70207eab974d_6 (e : Evidence) :
    review check_70207eab974d_6 e = .complete ↔ fulfilled check_70207eab974d_6 e :=
  complete_iff check_70207eab974d_6 e
example : tests check_70207eab974d_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第十四条（节选）　养犬管理服务费收取和使用情况应当定期向社会公布。
周期办理
-/
def check_70207eab974d_14 : Rule := ⟨.period, "养犬管理服务费收取和使用情况", "定期", "向社会公布"⟩
theorem rule_70207eab974d_14 (e : Evidence) :
    review check_70207eab974d_14 e = .complete ↔ fulfilled check_70207eab974d_14 e :=
  complete_iff check_70207eab974d_14 e
example : tests check_70207eab974d_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市户外广告设置管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195b7c9deab7437
原文节选
第十三条（节选）　遇有大风、暴雨或者其他恶劣天气预警时，设置人应当立即采取有效安全措施，
立即办理
-/
def check_dbce7bd39cdd_13 : Rule := ⟨.time, "遇有大风、暴雨或者其他恶劣天气预警时，设置人", "立即", "采取有效安全措施"⟩
theorem rule_dbce7bd39cdd_13 (e : Evidence) :
    review check_dbce7bd39cdd_13 e = .complete ↔ fulfilled check_dbce7bd39cdd_13 e :=
  complete_iff check_dbce7bd39cdd_13 e
example : tests check_dbce7bd39cdd_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市碳酸钙产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684063e22a5b
原文节选
第二十三条（节选）　市、县（区）人民政府市场监督管理主管部门应当会同有关部门加强对碳酸钙产业领域及其关键技术环节的知识产权保护。
会同办理
-/
def check_611785c54e3e_23 : Rule := ⟨.joint, "市、县（区）人民政府市场监督管理主管部门", "会同有关部门", "加强对碳酸钙产业领域及其关键技术环节的知识产权保护"⟩
theorem rule_611785c54e3e_23 (e : Evidence) :
    review check_611785c54e3e_23 e = .complete ↔ fulfilled check_611785c54e3e_23 e :=
  complete_iff check_611785c54e3e_23 e
example : tests check_611785c54e3e_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第二十四条（节选）　市、县（区）人民政府应急部门、公安部门以及其他相关行政管理部门接到举报后应当及时调查处理，
及时办理
-/
def check_e6f6df3e5137_24 : Rule := ⟨.time, "市、县（区）人民政府应急部门、公安部门以及其他相关行政管理部门接到举报后", "及时", "调查处理"⟩
theorem rule_e6f6df3e5137_24 (e : Evidence) :
    review check_e6f6df3e5137_24 e = .complete ↔ fulfilled check_e6f6df3e5137_24 e :=
  complete_iff check_e6f6df3e5137_24 e
example : tests check_e6f6df3e5137_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市黄姚古镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01638a6402e24ac5
原文节选
第十五条（节选）　应当及时清运建筑垃圾，
及时办理
-/
def check_ce885d2d1320_15 : Rule := ⟨.time, "", "及时", "清运建筑垃圾"⟩
theorem rule_ce885d2d1320_15 (e : Evidence) :
    review check_ce885d2d1320_15 e = .complete ↔ fulfilled check_ce885d2d1320_15 e :=
  complete_iff check_ce885d2d1320_15 e
example : tests check_ce885d2d1320_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《贺州市龟石水库饮用水水源保护规定》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197bfed45be7b9f
原文节选
第十六条（节选）　对不属于本机构职责范围内处理的违法行为，应当及时向有关行政部门报告，
及时办理
-/
def check_9547c38a30c2_16 : Rule := ⟨.time, "对不属于本机构职责范围内处理的违法行为，", "及时", "向有关行政部门报告"⟩
theorem rule_9547c38a30c2_16 (e : Evidence) :
    review check_9547c38a30c2_16 e = .complete ↔ fulfilled check_9547c38a30c2_16 e :=
  complete_iff check_9547c38a30c2_16 e
example : tests check_9547c38a30c2_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
