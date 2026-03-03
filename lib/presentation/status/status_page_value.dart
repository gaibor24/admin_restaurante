enum StatusPage { initial, complete, error, errorConnectionInternet, loading }

// class StatusModel {
//   final dynamic data;
//   final StatusPage status;

//   StatusModel({
//     required this.data,
//     required this.status,
//   });
// }

// class StatusService {
//   Future<StatusModel> getData({
//     required Either<DomainException, dynamic> data,
//   }) async {
//     return data.fold(
//       (l) {
//         return StatusModel(data: null, status: StatusPage.error);
//       },
//       (r) {
//         return StatusModel(data: r, status: StatusPage.complete);
//       },
//     );
//   }
// }
