import LocalLaw.AssignedOffices

/- 仅核对引文指明的承办机构与办理环节。适用条件、管辖、授权、下一环节和法律后果另核。
机构和行为类别用于检索，匹配时仍须结合完整原文。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AssignedOffices

/- 《唐山市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eca27cbf87232
原文节选
第二十三条（节选）　违反本条例第七条、第八条、第九条、第十条规定，擅自进行地名命名、更名的，由有审批权的行政机关责令限期补办手续或者停止使用；
明示承办与办理环节
-/
def check_314aa3062457_23 : Rule :=
  ⟨"违反本条例第七条、第八条、第九条、第十条规定，擅自进行地名命名、更名的，", false, .body, "有审批权的行政机关", .order, "责令限期补办手续或者停止使用"⟩
theorem rule_314aa3062457_23 (e : Evidence) :
    review check_314aa3062457_23 e = .matched ↔ confirmed check_314aa3062457_23 e :=
  matched_iff check_314aa3062457_23 e
example : tests check_314aa3062457_23 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第十七条（节选）　县人民政府所在地镇的总体规划，由县人民政府组织编制和修改，
明示承办与办理环节
-/
def check_67ab0d795a1d_17 : Rule :=
  ⟨"县人民政府所在地镇的总体规划，", false, .government, "县人民政府", .operation, "组织编制和修改"⟩
theorem rule_67ab0d795a1d_17 (e : Evidence) :
    review check_67ab0d795a1d_17 e = .matched ↔ confirmed check_67ab0d795a1d_17 e :=
  matched_iff check_67ab0d795a1d_17 e
example : tests check_67ab0d795a1d_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .matched, .wrongOffice, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《唐山市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca52536ad6bc1
原文节选
第八条（节选）　市、县级城市绿化行政主管部门、自然资源和规划行政主管部门根据城市总体规划编制城市绿地系统规划，经本级人民政府批准后，由城市绿化行政主管部门组织实施。
明示承办与办理环节
-/
def check_5a6112abb562_8 : Rule :=
  ⟨"市、县级城市绿化行政主管部门、自然资源和规划行政主管部门根据城市总体规划编制城市绿地系统规划，经本级人民政府批准后，", false, .department, "城市绿化行政主管部门", .operation, "组织实施"⟩
theorem rule_5a6112abb562_8 (e : Evidence) :
    review check_5a6112abb562_8 e = .matched ↔ confirmed check_5a6112abb562_8 e :=
  matched_iff check_5a6112abb562_8 e
example : tests check_5a6112abb562_8 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《唐山市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281c593f5d7f
原文节选
第十七条（节选）　志愿服务标识的制定和使用由市志愿服务指导委员会确定，
明示承办与办理环节
-/
def check_871dc37d252a_17 : Rule :=
  ⟨"志愿服务标识的制定和使用", false, .committee, "市志愿服务指导委员会", .decision, "确定"⟩
theorem rule_871dc37d252a_17 (e : Evidence) :
    review check_871dc37d252a_17 e = .matched ↔ confirmed check_871dc37d252a_17 e :=
  matched_iff check_871dc37d252a_17 e
example : tests check_871dc37d252a_17 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .wrongOffice, .wrongOffice,
     .wrongStep, .matched, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五十二条（节选）　违反本条例第十九条规定发布商品房预售广告的，由县级以上人民政府市场监管部门依法处理。
明示承办与办理环节
-/
def check_988c0010ec3c_52 : Rule :=
  ⟨"违反本条例第十九条规定发布商品房预售广告的，", false, .department, "县级以上人民政府市场监管部门", .response, "依法处理"⟩
theorem rule_988c0010ec3c_52 (e : Evidence) :
    review check_988c0010ec3c_52 e = .matched ↔ confirmed check_988c0010ec3c_52 e :=
  matched_iff check_988c0010ec3c_52 e
example : tests check_988c0010ec3c_52 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《唐山市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d017955c1d3a61538
原文节选
第五十六条（节选）　违反本条例第四十二条规定，未取得营业执照擅自从事房地产中介服务的，由县级以上人民政府市场监管部门依法处理；
明示承办与办理环节
-/
def check_988c0010ec3c_56 : Rule :=
  ⟨"违反本条例第四十二条规定，未取得营业执照擅自从事房地产中介服务的，", false, .department, "县级以上人民政府市场监管部门", .response, "依法处理"⟩
theorem rule_988c0010ec3c_56 (e : Evidence) :
    review check_988c0010ec3c_56 e = .matched ↔ confirmed check_988c0010ec3c_56 e :=
  matched_iff check_988c0010ec3c_56 e
example : tests check_988c0010ec3c_56 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第十三条（节选）　市、县（市）区人民政府根据需要可建立有民族风格和地方特色的博物馆、陈列馆、纪念馆，由同级文化行政管理部门负责管理。
明示承办与办理环节
-/
def check_c63d367dcba8_13 : Rule :=
  ⟨"市、县（市）区人民政府根据需要可建立有民族风格和地方特色的博物馆、陈列馆、纪念馆，", false, .department, "同级文化行政管理部门", .operation, "负责管理"⟩
theorem rule_c63d367dcba8_13 (e : Evidence) :
    review check_c63d367dcba8_13 e = .matched ↔ confirmed check_c63d367dcba8_13 e :=
  matched_iff check_c63d367dcba8_13 e
example : tests check_c63d367dcba8_13 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .wrongStep, .wrongStep, .wrongStep, .wrongStep, .matched] := by rfl

/- 《唐山市职工工资集体协商条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018408117609674d
原文节选
第四十二条（节选）　企业方违反本条例第二十一条规定，扣发、降低协商代表劳动报酬、福利待遇的，由人力资源社会保障行政部门责令企业限期补发应得的劳动报酬、恢复并补偿福利待遇；
明示承办与办理环节
-/
def check_eebbfd0624f9_42 : Rule :=
  ⟨"企业方违反本条例第二十一条规定，扣发、降低协商代表劳动报酬、福利待遇的，", false, .department, "人力资源社会保障行政部门", .order, "责令企业限期补发应得的劳动报酬、恢复并补偿福利待遇"⟩
theorem rule_eebbfd0624f9_42 (e : Evidence) :
    review check_eebbfd0624f9_42 e = .matched ↔ confirmed check_eebbfd0624f9_42 e :=
  matched_iff check_eebbfd0624f9_42 e
example : tests check_eebbfd0624f9_42 =
    [.matched, .wrongStep, .wrongOffice, .bothWrong, .pending, .pending,
     .outside, .pending, .missing, .pending, .wrongOffice, .matched, .wrongOffice,
     .matched, .wrongStep, .wrongStep, .wrongStep, .wrongStep] := by rfl

end LocalLaw.Supplement
