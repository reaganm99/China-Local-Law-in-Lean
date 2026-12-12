import LocalLaw.Numeric

/- 每段依次列出法源、原文、建模片段、Lean 定义、定理与边界测试。
罚款只核对选定档次的上下限，输入为分，按单位计罚时输入单价。主体、情节和处罚决定由外部给定。
期限只核对原文日数与计日单位。先按适用口径给出已计入的天数，不推断起算、节假日、顺延及例外。
原文来自库内快照，版本以链接中的国家库 ID 标识。尚未逐条人工复核。
-/

namespace LocalLaw.Numeric

/- 《来宾市停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842c987ee80109
原文
第四十条　违反本条例第二十三条规定，有下列情形之一的，由城市管理主管部门责令限期改正；逾期不改正的，处二千元以上二万元以下罚款：
（一）违反第一项规定，未在出入口显著位置设置公告牌，公告停车场名称、营业执照、收费依据和标准、车位数量和监督电话等信息的；
（二）违反第四项规定，停车场设施、设备出现损坏未及时修复，不能保持正常运行的；
（三）违反第七项规定，无正当理由拒绝提供车辆停放服务的。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_ff808181842c27da01842c987ee80109 := inBand 200000 2000000
theorem rule_ff808181842c27da01842c987ee80109 (fen : Nat) :
    fine_ff808181842c27da01842c987ee80109 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_ff808181842c27da01842c987ee80109 199999, fine_ff808181842c27da01842c987ee80109 200000, fine_ff808181842c27da01842c987ee80109 2000000, fine_ff808181842c27da01842c987ee80109 2000001) =
    (false, true, true, false) := by decide

/- 《来宾市公共文化体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fa0269820706
原文
第二十七条　违反本条例第二十三条的规定，不按照公共文化体育设施性质、功能、用途使用设施，妨碍其正常运行；妨碍他人正常使用公共文化体育设施；妨碍公共文化体育设施安全和卫生管理，不听劝阻的，由市、县（市、区）人民政府文化行政主管部门、体育行政主管部门依据各自职责责令限期改正；造成公共文化体育设施损坏的，依法承担赔偿责任；处五十元以上五百元以下的罚款，情节严重的，处五百元以上五千元以下的罚款。
罚款区间 · 「五十元以上五百元以下的罚款」
-/
def fine_ff80808176f4df370176fa0269820706 := inBand 5000 50000
theorem rule_ff80808176f4df370176fa0269820706 (fen : Nat) :
    fine_ff80808176f4df370176fa0269820706 fen = true ↔ 5000 ≤ fen ∧ fen - 5000 ≤ 45000 :=
  offset_iff 5000 50000 fen (by decide)
example : (fine_ff80808176f4df370176fa0269820706 4999, fine_ff80808176f4df370176fa0269820706 5000, fine_ff80808176f4df370176fa0269820706 50000, fine_ff80808176f4df370176fa0269820706 50001) =
    (false, true, true, false) := by decide

/- 《来宾市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cecf061454b
原文
第三十一条　农贸市场开办者违反本条例第二十条第二项规定的，由市场监督管理部门责令改正；拒不改正的，处一百元以上一千元以下罚款。
罚款区间 · 「一百元以上一千元以下罚款」
-/
def fine_ff8081818f19d3bc018f5cecf061454b := inBand 10000 100000
theorem rule_ff8081818f19d3bc018f5cecf061454b (fen : Nat) :
    fine_ff8081818f19d3bc018f5cecf061454b fen = true ↔ 10000 ≤ fen ∧ fen - 10000 ≤ 90000 :=
  offset_iff 10000 100000 fen (by decide)
example : (fine_ff8081818f19d3bc018f5cecf061454b 9999, fine_ff8081818f19d3bc018f5cecf061454b 10000, fine_ff8081818f19d3bc018f5cecf061454b 100000, fine_ff8081818f19d3bc018f5cecf061454b 100001) =
    (false, true, true, false) := by decide

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文
第四十六条　违反本条例第三十二条第二款规定在北之江流域的河流、湖泊、水库等自然水体中进行造成水域环境污染的投饲养殖或者其他可能造成水体严重污染的水产养殖的，由县级以上人民政府渔业行政主管部门责令停止违法行为，限期改正；逾期不改正的，处五千元以上五万元以下的罚款，情节严重的，处五万元以上五十万元以下的罚款。
罚款区间 · 「五万元以上五十万元以下的罚款」
-/
def fine_ff8081819a7c97b2019aa07b5f6b72ef := inBand 5000000 50000000
theorem rule_ff8081819a7c97b2019aa07b5f6b72ef (fen : Nat) :
    fine_ff8081819a7c97b2019aa07b5f6b72ef fen = true ↔ 5000000 ≤ fen ∧ fen - 5000000 ≤ 45000000 :=
  offset_iff 5000000 50000000 fen (by decide)
example : (fine_ff8081819a7c97b2019aa07b5f6b72ef 4999999, fine_ff8081819a7c97b2019aa07b5f6b72ef 5000000, fine_ff8081819a7c97b2019aa07b5f6b72ef 50000000, fine_ff8081819a7c97b2019aa07b5f6b72ef 50000001) =
    (false, true, true, false) := by decide

/- 《来宾市城市二次供水管理条例（试行）》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0a3de1879d3
原文
第二十七条　违反本条例第二十一条规定，擅自停止二次供水未履行通知义务的，由二次供水主管部门责令改正，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff80818187c296200187f0a3de1879d3 := inBand 100000 1000000
theorem rule_ff80818187c296200187f0a3de1879d3 (fen : Nat) :
    fine_ff80818187c296200187f0a3de1879d3 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff80818187c296200187f0a3de1879d3 99999, fine_ff80818187c296200187f0a3de1879d3 100000, fine_ff80818187c296200187f0a3de1879d3 1000000, fine_ff80818187c296200187f0a3de1879d3 1000001) =
    (false, true, true, false) := by decide

/- 《来宾市忻城土司文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101638a6c7c263433
原文
第三十七条　违反本条例第二十六条第一款规定，未经允许拍摄土司馆藏文物的，由忻城县人民政府文物行政部门责令停止拍摄。
违反本条例第二十六条第二款规定，未经允许利用莫土司衙署进行实景演出、举办活动的，由忻城县人民政府文物行政部门责令停止演出或者举办活动；情节严重的，处二千元以上二万元以下罚款；造成文物以及文物场景损坏的，责令限期修复或者依法予以赔偿。
罚款区间 · 「二千元以上二万元以下罚款」
-/
def fine_2c90e5b96214c50101638a6c7c263433 := inBand 200000 2000000
theorem rule_2c90e5b96214c50101638a6c7c263433 (fen : Nat) :
    fine_2c90e5b96214c50101638a6c7c263433 fen = true ↔ 200000 ≤ fen ∧ fen - 200000 ≤ 1800000 :=
  offset_iff 200000 2000000 fen (by decide)
example : (fine_2c90e5b96214c50101638a6c7c263433 199999, fine_2c90e5b96214c50101638a6c7c263433 200000, fine_2c90e5b96214c50101638a6c7c263433 2000000, fine_2c90e5b96214c50101638a6c7c263433 2000001) =
    (false, true, true, false) := by decide

/- 《来宾市秸秆露天禁烧和综合利用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb0404017cde30053c0f43
原文
第三十三条　违反本条例规定露天焚烧秸秆的，由市、县（市、区）人民政府生态环境主管部门或者市、县（市、区）人民政府确定的监督管理部门责令改正，并可以处五百元以上二千元以下的罚款。
罚款区间 · 「五百元以上二千元以下的罚款」
-/
def fine_ff8081817cdb0404017cde30053c0f43 := inBand 50000 200000
theorem rule_ff8081817cdb0404017cde30053c0f43 (fen : Nat) :
    fine_ff8081817cdb0404017cde30053c0f43 fen = true ↔ 50000 ≤ fen ∧ fen - 50000 ≤ 150000 :=
  offset_iff 50000 200000 fen (by decide)
example : (fine_ff8081817cdb0404017cde30053c0f43 49999, fine_ff8081817cdb0404017cde30053c0f43 50000, fine_ff8081817cdb0404017cde30053c0f43 200000, fine_ff8081817cdb0404017cde30053c0f43 200001) =
    (false, true, true, false) := by decide

/- 《来宾市高层建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f48312a01e2
原文
第三十条　违反本条例规定，消防安全责任人未组织防火检查巡查，发现火灾隐患未及时督促整改或者自行整改，火灾隐患未消除不及时向消防救援机构报告的，由县级以上消防救援机构责令改正，逾期不改正的，处一千元以上一万元以下的罚款。
罚款区间 · 「一千元以上一万元以下的罚款」
-/
def fine_ff8080816f8ed853016f8f48312a01e2 := inBand 100000 1000000
theorem rule_ff8080816f8ed853016f8f48312a01e2 (fen : Nat) :
    fine_ff8080816f8ed853016f8f48312a01e2 fen = true ↔ 100000 ≤ fen ∧ fen - 100000 ≤ 900000 :=
  offset_iff 100000 1000000 fen (by decide)
example : (fine_ff8080816f8ed853016f8f48312a01e2 99999, fine_ff8080816f8ed853016f8f48312a01e2 100000, fine_ff8080816f8ed853016f8f48312a01e2 1000000, fine_ff8080816f8ed853016f8f48312a01e2 1000001) =
    (false, true, true, false) := by decide

end LocalLaw.Numeric
